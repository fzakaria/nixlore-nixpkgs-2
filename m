From: "deinferno" <deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-workstation: 16.2.3 -> 17.0.0 and support macOS guests
Date: Thu, 24 Nov 2022 10:07:18 +0000
Message-ID: <200664.rc1031324036@nixpkgs.nixlore.dev>
In-Reply-To: <200664.patch.e23dc698987b@nixpkgs.nixlore.dev>
References: <200664@nixpkgs.nixlore.dev> <200664.patch.e23dc698987b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200664#discussion_r1031324036
X-GitHub-Login: deinferno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/vmware-workstation/default.nix b/pkgs/applications/virtualization/vmware-workstation/default.nix
> @@ -73,15 +79,47 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  darwinIsoSrc = if enableMacOSGuests then fetchurl {
> +    url = "https://softwareupdate.vmware.com/cds/vmw-desktop/fusion/${fusionVersion}/${fusionBuild}/x86/core/com.vmware.fusion.zip.tar";
> +    sha256 = "sha256-cSboek+nhkVj8rjdic6yzWQfjXiiLlch6gBWn73BzRU=";
> +  } else null;
> +
> +  unlockerSrc = if enableMacOSGuests then fetchFromGitHub {

~~Here too~~
