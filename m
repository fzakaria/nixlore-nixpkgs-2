From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lightdm-slick-greeter: init at 1.5.9
Date: Mon, 01 Aug 2022 21:05:26 +0000
Message-ID: <184409.rc934919358@nixpkgs.nixlore.dev>
In-Reply-To: <184409.patch.81e4c5cc151b@nixpkgs.nixlore.dev>
References: <184409@nixpkgs.nixlore.dev> <184409.patch.81e4c5cc151b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184409#discussion_r934919358
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/lightdm-slick-greeter/default.nix b/pkgs/applications/display-managers/lightdm-slick-greeter/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "lightdm-slick-greeter";
> +  version = "1.5.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "linuxmint";
> +    repo = "slick-greeter";
> +    rev = "f1527015df9d0315c0a2344de0a91bea1559484e";

This shouldn't refer to a random git revision, but instead a release tag. If that does not exist, we follow the following format for `version`: `0.pre+<date>` where `<date>` is the date of the commit.
