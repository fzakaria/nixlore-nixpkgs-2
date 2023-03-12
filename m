From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] avrlibc: build faster, make attiny devices work
Date: Sun, 12 Mar 2023 07:27:07 +0000
Message-ID: <220442.rc1133200853@nixpkgs.nixlore.dev>
In-Reply-To: <220442.rc1133137454@nixpkgs.nixlore.dev>
References: <220442@nixpkgs.nixlore.dev> <220442.rc1133137454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220442#discussion_r1133200853
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/avr/libc/setup-hook.sh b/pkgs/development/misc/avr/libc/setup-hook.sh
> @@ -0,0 +1 @@
> +export NIX_CFLAGS_COMPILE_avr=-B@out@/avr/lib

can't think of a reason to set this instead of plain `CFLAGS` for avr, but you're right. appending is much safer.
