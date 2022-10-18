From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slade: 3.1.1.5 -> 3.2.1
Date: Tue, 18 Oct 2022 19:31:22 +0000
Message-ID: <193973.rc998629911@nixpkgs.nixlore.dev>
In-Reply-To: <193973.rc986595908@nixpkgs.nixlore.dev>
References: <193973@nixpkgs.nixlore.dev> <193973.rc986595908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193973#discussion_r998629911
X-GitHub-Login: SuperSandro2000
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

I would need to go into the source code or we use buildPackages.
