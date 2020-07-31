From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Fri, 31 Jul 2020 00:40:30 +0000
Message-ID: <92106.c666838451@nixpkgs.nixlore.dev>
In-Reply-To: <92106@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#issuecomment-666838451
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ju1m I'm also experiencing a small regression - The directory `/var/lib/transmission/Downloads` is always created when the service restarts, although I have set `download-dir = "/var/lib/transmission/downloads;` (lowercase).

Instead of tricking `transmission-daemon` into always using `/var/lib/transmission/Downloads`, I've rewritten the `BindPaths=` logic using `RootDirectory=`, this will avoid creating this directory when another one is configured, and this will show the configured path in the RPC clients instead of always showing `/var/lib/transmission/Downloads` like previously.
