From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodi: web interface doesn't work
Date: Thu, 30 Dec 2021 19:18:57 +0000
Message-ID: <145116.c1003152415@nixpkgs.nixlore.dev>
In-Reply-To: <145116@nixpkgs.nixlore.dev>
References: <145116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145116#issuecomment-1003152415
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's a bummer kodi doesn't log something obvious in this case. I figured this out by strace-ing kodi both with things working and without things working. I saw a sequence of syscalls that I realized were likely a call to `realpath`, and that was enough of a clue to start reading the relevant kodi code.
