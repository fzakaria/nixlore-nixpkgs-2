From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_6_2.nvidia_x11_legacy470: add patch
Date: Tue, 14 Mar 2023 19:32:01 +0000
Message-ID: <220003.rc1136089595@nixpkgs.nixlore.dev>
In-Reply-To: <220003.patch.1e338049757a@nixpkgs.nixlore.dev>
References: <220003@nixpkgs.nixlore.dev> <220003.patch.1e338049757a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220003#discussion_r1136089595
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -71,6 +71,16 @@ rec {
> [...]
>      persistencedSha256 = "sha256-/2h90Gq9NQd9Q+9eLVE6vrxXmINXxlLcSNOHxKToOEE=";
> +
> +    prePatch = "pushd kernel";
> +    postPatch = "popd";
> +
> +    patches = [
> +      # source: https://gist.github.com/joanbm/963906fc6772d8955faf1b9cc46c6b04
> +      ./nvidia-470xx-fix-linux-6.2.patch

I think he meant it like:
```suggestion
      (fetchpatch {
        url = "https://gist.githubusercontent.com/joanbm/963906fc6772d8955faf1b9cc46c6b04/raw/0f99aa10d47b524aa0e6e3845664deac3a1ad9d9/nvidia-470xx-fix-linux-6.2.patch";
        hash = "sha256-***************";
       })
```

The comment would be in case of it being sourced from a PR.
