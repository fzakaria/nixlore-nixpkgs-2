From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slade: 3.1.1.5 -> 3.2.1
Date: Fri, 28 Oct 2022 01:22:35 +0000
Message-ID: <193973.rc1007508452@nixpkgs.nixlore.dev>
In-Reply-To: <193973.rc986595908@nixpkgs.nixlore.dev>
References: <193973@nixpkgs.nixlore.dev> <193973.rc986595908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193973#discussion_r1007508452
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/slade/default.nix b/pkgs/applications/misc/slade/default.nix
> @@ -1,18 +1,26 @@
> [...]
>  
>    nativeBuildInputs = [ cmake pkg-config zip ];
> -  buildInputs = [ wxGTK gtk2 sfml fluidsynth curl freeimage ftgl glew ];
> +  buildInputs =
> +    [ wxGTK gtk2 sfml fluidsynth curl freeimage ftgl glew lua mpg123 ];
> +
> +  cmakeFlags = [
> +    "-DwxWidgets_CONFIG_EXECUTABLE=${wxGTK}/bin/wx-config"

In fact, we only have to add `which` in `nativeBuildInputs`, see [here](https://github.com/sirjuddington/SLADE/blob/master/src/CMakeLists.txt#L20).
