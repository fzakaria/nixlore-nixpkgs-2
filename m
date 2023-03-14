From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_6_2.nvidia_x11_legacy470: add patch
Date: Tue, 14 Mar 2023 20:07:03 +0000
Message-ID: <220003.rc1136133673@nixpkgs.nixlore.dev>
In-Reply-To: <220003.patch.1e338049757a@nixpkgs.nixlore.dev>
References: <220003@nixpkgs.nixlore.dev> <220003.patch.1e338049757a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220003#discussion_r1136133673
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -71,6 +71,20 @@ rec {
> [...]
>      settingsSha256 = "sha256-ryUSiI8PsY3knkJLg0k1EmyYW5OWkhuZma/hmXNuojw=";
>      persistencedSha256 = "sha256-/2h90Gq9NQd9Q+9eLVE6vrxXmINXxlLcSNOHxKToOEE=";
> +
> +    prePatch = "pushd kernel";
> +    postPatch = "popd";
> +
> +    patches = [
> +      (fetchpatch {

```suggestion
      # https://gist.github.com/joanbm/963906fc6772d8955faf1b9cc46c6b04
      (fetchpatch {
```
