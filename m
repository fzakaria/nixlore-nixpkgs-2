From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Tue, 11 Apr 2023 22:00:23 +0000
Message-ID: <225401.rc1163372769@nixpkgs.nixlore.dev>
In-Reply-To: <225401@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1163372769
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-php.nix b/pkgs/build-support/php/build-php.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +let
> +  vendor = stdenvNoCC.mkDerivation (finalAttrs: {
> +    inherit src version;
> +
> +    pname = "${pname}-vendor";
> +
> +    nativeBuildInputs = [

`unzip` should probably be available to avoid the potential issues mentioned in the Composer FAQ: https://github.com/composer/composer/blob/4e1774518002b0be4365fe62ce220b2011c2b4bf/doc/articles/troubleshooting.md?plain=1#L365-L369

Be aware that `unzip` is locale dependent, see #176253 for more information


Also note that other archive formats require some tools to be present to be unpacked, looking at the code I noted:
* xz: https://github.com/composer/composer/blob/4e1774518002b0be4365fe62ce220b2011c2b4bf/src/Composer/Downloader/XzDownloader.php#L29
* rar: https://github.com/composer/composer/blob/4e1774518002b0be4365fe62ce220b2011c2b4bf/src/Composer/Downloader/RarDownloader.php#L37
