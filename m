From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/miniflux: fix startup failure caused by improper SystemCallFilter
Date: Sun, 23 Oct 2022 12:17:12 +0000
Message-ID: <197302.rc1002700908@nixpkgs.nixlore.dev>
In-Reply-To: <197302.rc1002670769@nixpkgs.nixlore.dev>
References: <197302@nixpkgs.nixlore.dev> <197302.rc1002670769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197302#discussion_r1002700908
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -116,7 +116,7 @@ in
>          RestrictRealtime = true;
>          RestrictSUIDSGID = true;
>          SystemCallArchitectures = "native";
> -        SystemCallFilter = [ "@system-service" "~@privileged" "~@resources" ];
> +        SystemCallFilter = [ "@system-service" ];

> vm-test-run-miniflux> withoutSudo # [   27.072224] audit: type=1326 audit(1666527247.100:94): auid=4294967295 uid=64274 gid=64274 ses=4294967295 subj=kernel pid=905 comm="miniflux" exe="/nix/store/jwbva1d4xh3mrivhvry6mqvfn85nddam-miniflux-2.0.39/bin/miniflux" sig=31 arch=c000003e syscall=160 compat=0 ip=0x4043ee code=0x80000000

That's setrlimit, which is part of `@resources`. My theory is that the golang runtime started using that syscall in 1.19.

Please restore `"~@privileged"`, it is not required and should be forbidden.
