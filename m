From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] emacs: Make gccemacs build on darwin
Date: Sun, 30 Aug 2020 02:32:12 +0000
Message-ID: <94637.rc479712385@nixpkgs.nixlore.dev>
In-Reply-To: <94637.rc478064478@nixpkgs.nixlore.dev>
References: <94637@nixpkgs.nixlore.dev> <94637.rc478064478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94637#discussion_r479712385
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -145,7 +145,7 @@ stdenv.mkDerivation {
>          ln -s $ldPath/${targetPrefix}as $out/bin/${targetPrefix}as
>        fi
>  
> -    '' + (if !useMacosReexportHack then ''
> +    '' + (if !useMacosReexportHack then optionalString (!targetPlatform.isDarwin) ''

To be clear, I mean what you observed makes senses. You should still revert this line like Matt said. We'd ned to do something else to fixed wrapped plan GNU binutils anyways, and that's best done in a later commit.
