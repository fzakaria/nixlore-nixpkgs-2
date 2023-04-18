From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/stdenv/meta.chapter.md: explain difference between broken and badPlatforms
Date: Tue, 18 Apr 2023 11:01:26 +0000
Message-ID: <225272.rc1169863461@nixpkgs.nixlore.dev>
In-Reply-To: <225272.patch.75bbbbd39b15@nixpkgs.nixlore.dev>
References: <225272@nixpkgs.nixlore.dev> <225272.patch.75bbbbd39b15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225272#discussion_r1169863461
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -182,7 +182,9 @@ meta.hydraPlatforms = [];
>  
>  ### `broken` {#var-meta-broken}
>  
> -If set to `true`, the package is marked as "broken", meaning that it won’t show up in `nix-env -qa`, and cannot be built or installed. Such packages should be removed from Nixpkgs eventually unless they are fixed.
> +If set to `true`, the package is marked as "broken", meaning that it won’t show up in `nix-env -qa`, and cannot be built or installed unless the environment variable `NIXPKGS_ALLOW_BROKEN` is set. Such unconditionally-broken packages should be removed from Nixpkgs eventually unless they are fixed.

We should go away from suggesting `nix-env -q`, since search.nixos.org is strictly more useful these days, and properly maintained.

```suggestion
If set to `true`, the package is marked as "broken", meaning that it won’t show up in [search.nixos.org](https://search.nixos.org/packages), and cannot be built or installed unless the environment variable [`NIXPKGS_ALLOW_BROKEN`](#opt-allowBroken) is set.
Such unconditionally-broken packages should be removed from Nixpkgs eventually unless they are fixed.
```
