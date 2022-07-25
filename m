From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass*: build with Go with CL417615
Date: Mon, 25 Jul 2022 06:19:22 +0000
Message-ID: <182784.rc928505875@nixpkgs.nixlore.dev>
In-Reply-To: <182784.patch.88415923b578@nixpkgs.nixlore.dev>
References: <182784@nixpkgs.nixlore.dev> <182784.patch.88415923b578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182784#discussion_r928505875
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2601,15 +2601,47 @@ with pkgs;
> [...]
> +  gopass-summon-provider = callPackage ../tools/security/gopass/summon.nix {
> +    # pinned due to https://github.com/gopasspw/gopass/issues/2280
> +    # when go_1_18 is bumped to 1.18.5 please remove __buildGo1183Module
> +    buildGoModule = __buildGo1183Module;
> +  };
>  
> -  gopass-summon-provider = callPackage ../tools/security/gopass/summon.nix { };
> +  # go 1.18 requires a newer Apple SDK to be build. See commit message for more details.

doesn't make sense, commit message doesn't include this detail.
```suggestion
  # go 1.18 requires a newer Apple SDK to be build.
```
