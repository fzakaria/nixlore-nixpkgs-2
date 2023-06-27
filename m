From: "rodrgz" <rodrgz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wluma: 4.1.2 -> 4.2.0
Date: Tue, 27 Jun 2023 14:50:32 +0000
Message-ID: <226427.rc1243885861@nixpkgs.nixlore.dev>
In-Reply-To: <226427.patch.a6ebd8a2ae61@nixpkgs.nixlore.dev>
References: <226427@nixpkgs.nixlore.dev> <226427.patch.a6ebd8a2ae61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226427#discussion_r1243885861
X-GitHub-Login: rodrgz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wluma/default.nix b/pkgs/tools/wayland/wluma/default.nix
> @@ -37,11 +38,12 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
>    postInstall = ''
>      wrapProgram $out/bin/wluma \
> -      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ vulkan-loader ]}"
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ wayland ]}"
>    '';
>  
>    meta = with lib; {

please add changelog in meta, like:
`changelog = "https://github.com/maximbaz/wluma/releases/tag/${version}";`
