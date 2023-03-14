From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracee: 0.11.0 -> 0.13.0
Date: Tue, 14 Mar 2023 11:58:11 +0000
Message-ID: <220216.rc1135431498@nixpkgs.nixlore.dev>
In-Reply-To: <220216.rc1135249615@nixpkgs.nixlore.dev>
References: <220216@nixpkgs.nixlore.dev> <220216.rc1135249615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220216#discussion_r1135431498
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tracee/default.nix b/pkgs/tools/security/tracee/default.nix
> @@ -59,27 +56,33 @@ buildGoModule rec {
>    # see passthru.tests.integration
>    doCheck = false;
>  
> +  outputs = [ "out" "bin" "legacy" "lib" "share" ];

The main benefit of multiple outputs is mostly to reduce closure size. If the separate outputs are links to the bigger one then they can't be installed separately. So it is more complicated without providing much gain. I think I'd prefer just `out` and `lib` too.
