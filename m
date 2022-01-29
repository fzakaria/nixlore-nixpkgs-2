From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: fix mincore filtering
Date: Sat, 29 Jan 2022 17:12:22 +0000
Message-ID: <148695.c1024949975@nixpkgs.nixlore.dev>
In-Reply-To: <148695@nixpkgs.nixlore.dev>
References: <148695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148695#issuecomment-1024949975
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug is still unfixed.
I'm getting deployment errors on my systems due to `systemd-analyze verify` checks for service units, which fail for `nginx`.

Let's remove mincore for now and maybe re-add it to **all** services that use negative syscall filters in a separate PR.
