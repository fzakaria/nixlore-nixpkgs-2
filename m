From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nix-serve:_cannot_determine_user=E2=80=99s_home_directory?=
Date: Sun, 16 Jan 2022 09:18:28 +0000
Message-ID: <154260.c1013839281@nixpkgs.nixlore.dev>
In-Reply-To: <154260@nixpkgs.nixlore.dev>
References: <154260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154260#issuecomment-1013839281
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this issue today. After debugging a little bit it seems the `nix-serve` user has somehow changed to `62540` on two of my systems.

```
.rw------- 62540 root 118 B  Sat Nov 27 15:38:18 2021  binary-cache.pem
```

```
Jan 16 19:09:43 ga-z77-d3h nix-serve-start[17781]: 2022/01/16-19:09:43 Starman::Server (type Net::Server::PreFork) starting! pid(17781)
Jan 16 19:09:43 ga-z77-d3h nix-serve-start[17781]: Binding to TCP port 5000 on host 0.0.0.0 with IPv4
Jan 16 19:09:43 ga-z77-d3h nix-serve-start[17781]: Setting gid to "62540 62540 62540"
Jan 16 19:09:47 ga-z77-d3h nix-serve-start[17812]: cannot determine user's home directory at /nix/store/m8m51qj8zpi3gjiglg1lkpvyva1fk4n0-nix-serve-0.2-e4675e3/libexec/nix-serve/nix-serve.psgi line 26
```
