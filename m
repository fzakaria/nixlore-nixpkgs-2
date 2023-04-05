From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracee: 0.11.0 -> 0.13.0
Date: Wed, 05 Apr 2023 08:59:18 +0000
Message-ID: <220216.rc1158232662@nixpkgs.nixlore.dev>
In-Reply-To: <220216.rc1135249615@nixpkgs.nixlore.dev>
References: <220216@nixpkgs.nixlore.dev> <220216.rc1135249615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220216#discussion_r1158232662
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tracee/default.nix b/pkgs/tools/security/tracee/default.nix
> @@ -59,27 +56,33 @@ buildGoModule rec {
>    # see passthru.tests.integration
>    doCheck = false;
>  
> +  outputs = [ "out" "bin" "legacy" "lib" "share" ];

I have dropped the legacy bins because the tracee team advised it. Now there are less outputs but it's staying as-is. `tracee` can be used perfectly fine without the share dir, it's just a pack of rules that people may or may not use but it will come by default via `outputsToInstall` instead of linking now
