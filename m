From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_6_2.nvidia_x11_legacy470: add patch
Date: Tue, 14 Mar 2023 19:59:16 +0000
Message-ID: <220003.rc1136124915@nixpkgs.nixlore.dev>
In-Reply-To: <220003.rc1136089595@nixpkgs.nixlore.dev>
References: <220003@nixpkgs.nixlore.dev> <220003.rc1136089595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220003#discussion_r1136124915
X-GitHub-Login: superherointj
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

> Are you sure this should be applies to unofficial patches?

I am not aware that is a problem.

> Because a similar patch was merged in #206200 using the method I am currently using.

`fetchpatch` is cleaner, references patch source directly, it is usually the preferred way.
