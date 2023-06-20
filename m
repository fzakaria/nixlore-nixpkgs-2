From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input-leap: init at unstable-2023-05-24
Date: Tue, 20 Jun 2023 17:19:20 +0000
Message-ID: <216003.rc1235575924@nixpkgs.nixlore.dev>
In-Reply-To: <216003.rc1215048916@nixpkgs.nixlore.dev>
References: <216003@nixpkgs.nixlore.dev> <216003.rc1215048916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216003#discussion_r1235575924
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/input-leap/default.nix b/pkgs/applications/misc/input-leap/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-DINPUTLEAP_REVISION=${builtins.substring 0 8 src.rev}"
> +  ] ++ lib.optional (libei != null) "-DINPUTLEAP_BUILD_LIBEI=ON";
> +
> +  dontWrapGApps = true;
> +
> +  # Arguments to be passed to `makeWrapper`, only used by qt5’s mkDerivation

My apologies, I always forget how to avoid double wrapping, so went to the manual https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-double-wrapped and I just used the example from there. Feel free to remove if you want
