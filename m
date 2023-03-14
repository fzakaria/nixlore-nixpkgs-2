From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracee: 0.11.0 -> 0.13.0
Date: Tue, 14 Mar 2023 11:01:31 +0000
Message-ID: <220216.rc1135367868@nixpkgs.nixlore.dev>
In-Reply-To: <220216.rc1135249615@nixpkgs.nixlore.dev>
References: <220216@nixpkgs.nixlore.dev> <220216.rc1135249615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220216#discussion_r1135367868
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

I'm not sure how the split makes it harder to consume?

I kept the main "out" very useful having pretty much everything a user will need but giving separate outputs means if you know you only need the main `tracee` binary it's there under `tracee.bin`
Legacy output will disappear once that's removed in the future. Upstream maintainers have given the greenlight to remove it now though & shouldn't be a problem for our unstable channel so I can drop that early

I guess rather than linking I could depend on `outputsToInstall`?
