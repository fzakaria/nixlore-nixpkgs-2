From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findimagedupes: init at 2.19.1
Date: Sun, 30 Jan 2022 19:35:48 +0000
Message-ID: <144306.rc795238403@nixpkgs.nixlore.dev>
In-Reply-To: <144306.rc795107791@nixpkgs.nixlore.dev>
References: <144306@nixpkgs.nixlore.dev> <144306.rc795107791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144306#discussion_r795238403
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/findimagedupes/default.nix b/pkgs/development/perl-modules/findimagedupes/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    substituteInPlace findimagedupes \
> +      --replace "DIRECTORY => '/usr/local/lib/findimagedupes';" "DIRECTORY => '/tmp';" \
> +      --replace "Graphics::Magick" "Image::Magick"
> +  '';
> +
> +  buildPhase = "
> +    runHook preBuild
> +    ${perl}/bin/pod2man findimagedupes > findimagedupes.1

since the script itself is a perl-script. it will always be needed.
