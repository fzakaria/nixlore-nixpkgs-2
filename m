From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findimagedupes: init at 2.19.1
Date: Sun, 30 Jan 2022 19:35:04 +0000
Message-ID: <144306.rc795238296@nixpkgs.nixlore.dev>
In-Reply-To: <144306.rc795107791@nixpkgs.nixlore.dev>
References: <144306@nixpkgs.nixlore.dev> <144306.rc795107791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144306#discussion_r795238296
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

same result as above:
```
/home/user/.nix-profile/bin/findimagedupes: /nix/store/5w6rgxdanp5iszg3rfqgfx9131drxixj-findimagedupes-2.19.1/bin/.findimagedupes-wrapped: /usr/bin/perl: bad interpreter: No such file or directory
/home/user/.nix-profile/bin/findimagedupes: line 3: /nix/store/5w6rgxdanp5iszg3rfqgfx9131drxixj-findimagedupes-2.19.1/bin/.findimagedupes-wrapped: Success
```
