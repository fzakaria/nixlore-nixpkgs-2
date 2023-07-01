From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sox: use fetchgit instead of sourceforge unreliable snapshot url
Date: Sat, 01 Jul 2023 21:10:07 +0000
Message-ID: <240766.rc1248976876@nixpkgs.nixlore.dev>
In-Reply-To: <240766.patch.30bce9e5d1dd@nixpkgs.nixlore.dev>
References: <240766@nixpkgs.nixlore.dev> <240766.patch.30bce9e5d1dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240766#discussion_r1248976876
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/audio/sox/default.nix b/pkgs/applications/misc/audio/sox/default.nix
> @@ -39,8 +39,9 @@ stdenv.mkDerivation rec {
>    pname = "sox";
>    version = "unstable-2021-05-09";
>  
> -  src = fetchzip {
> -    url = "https://sourceforge.net/code-snapshots/git/s/so/sox/code.git/sox-code-42b3557e13e0fe01a83465b672d89faddbe65f49.zip";
> +  src = fetchgit {
> +    url = "https://git.code.sf.net/p/sox/code";

Would make this change a no-op and thus saving us the mass-rebuild :)

```suggestion
  src = fetchgit {
    name = "source";
    url = "https://git.code.sf.net/p/sox/code";
```

Edit: This also means that this could, theoretically, target `master` instead of `staging`. Up to you. But if you do decide to change the branch, please be careful, mark your PR as draft, and follow the instructions at https://github.com/NixOS/nixpkgs/blob/7d25c067b95591c3ea65d7fd1d5057c92812d0a4/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging :)
