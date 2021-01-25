From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: fix build when desktop file does not exist
Date: Mon, 25 Jan 2021 12:04:40 +0000
Message-ID: <110721.rc563672239@nixpkgs.nixlore.dev>
In-Reply-To: <110721.rc563436259@nixpkgs.nixlore.dev>
References: <110721@nixpkgs.nixlore.dev> <110721.rc563436259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110721#discussion_r563672239
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -143,7 +143,7 @@ stdenv.mkDerivation rec {
>  
>    postFixup = ''
>      # the .desktop is both invalid and pointless
> -    rm $out/share/applications/qemu.desktop
> +    rm $out/share/applications/qemu.desktop || true

> Some of our builds are not producing .desktop files

Did not know that. Maybe add a comment about this.
