From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-cli: init at 0.0.7
Date: Fri, 29 Oct 2021 16:53:41 +0000
Message-ID: <142850.rc739396269@nixpkgs.nixlore.dev>
In-Reply-To: <142850.rc735603437@nixpkgs.nixlore.dev>
References: <142850@nixpkgs.nixlore.dev> <142850.rc735603437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142850#discussion_r739396269
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scala-cli/default.nix b/pkgs/development/tools/build-managers/scala-cli/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  unpackPhase = ''
> +    cat $src | gzip -d > scala-cli
> +  '';
> +
> +  nativeBuildInputs = [
> +    zlib
> +    stdenv.cc.cc

Yeah the `nativeBuildInputs` should be `buildInputs`, this is currently adding zlib & compiler libs for the build platform. Cross-compiling will fail. Also everything in `buildInputs` is only needed at build time -> `nativeBuildInputs`.

![Bildschirmfoto_2021-10-29_17-35-32](https://user-images.githubusercontent.com/23431373/139469875-fde9b30d-feae-45eb-894f-81ab438b0f27.png)
