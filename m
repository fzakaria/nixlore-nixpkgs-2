From: "mawildoer" <mawildoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fetching paths from cache.nixos.org can get 'stuck'
Date: Wed, 03 Jun 2026 16:54:53 +0000
Message-ID: <160289.c4614784149@nixpkgs.nixlore.dev>
In-Reply-To: <160289@nixpkgs.nixlore.dev>
References: <160289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160289#issuecomment-4614784149
X-GitHub-Login: mawildoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hitting this repeatedly and I thiiiink what's happening, at least in my case is a deadlock between the `nix copy` client and nix daemon, along roughly these lines

During nix copy, the flow requires both sides to send and receive on the same socket:
1. Client sends NAR data (large, potentially hundreds of MB) to daemon
2. Daemon needs to send back acknowledgments/responses while receiving
```
  Client                          Unix Socket                         Daemon
     |                                                                   |
     |--- write(NAR chunk) -----> [send buffer FULL] -------> [recv buffer FULL]
     |    BLOCKED in                                           BLOCKED in
     |    sock_alloc_send_pskb                                 unix_stream_read_generic
     |                                                                   |
     |    Can't read daemon's     <----- [response data] ----  Can't send
     |    response because                                     response because
     |    blocked on write                                     blocked on read
```
- Client is blocked trying to write more NAR data, but the socket send buffer is full (214KB queued)
- Daemon is blocked trying to read, but it's expecting a protocol header/command, not the raw NAR data already sitting in its 197KB recv buffer
- Neither side can make progress because each is waiting for the other to drain data first

Certainly not sure here, but in my case I've been hitting ~80 zombie copy processes that seem to log-jam. Killing them will almost instantly fix it
