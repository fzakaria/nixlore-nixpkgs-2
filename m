From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: remove references to dmd-bootstrap
Date: Sat, 23 Sep 2023 04:38:19 +0000
Message-ID: <111525.rc1334919385@nixpkgs.nixlore.dev>
In-Reply-To: <111525.rc1334917661@nixpkgs.nixlore.dev>
References: <111525@nixpkgs.nixlore.dev> <111525.rc1334917661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111525#discussion_r1334919385
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/generic.nix b/pkgs/development/compilers/dmd/generic.nix
> @@ -209,6 +211,12 @@ stdenv.mkDerivation rec {
>      runHook postInstall
>    '';
>  
> +  preFixup = ''
> +    find $out/bin -type f -exec ${removeReferencesTo}/bin/remove-references-to -t ${HOST_DMD} '{}' +

Good catch
