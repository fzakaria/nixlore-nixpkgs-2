From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: add curl into crashreporter rpath
Date: Tue, 08 Nov 2022 07:55:52 +0000
Message-ID: <200102.rc1016250554@nixpkgs.nixlore.dev>
In-Reply-To: <200102.rc1016203436@nixpkgs.nixlore.dev>
References: <200102@nixpkgs.nixlore.dev> <200102.rc1016203436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200102#discussion_r1016250554
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -534,6 +535,10 @@ buildStdenv.mkDerivation ({
>      }
>    '';
>  
> +  postFixup = lib.optionalString crashreporterSupport ''
> +    patchelf --add-rpath "${lib.makeLibraryPath [ curl ]}" $out/lib/${binaryName}/crashreporter

I confirm that `thunderbird-unwrapped` builds now and its `crashreporter` binary looks OK.
