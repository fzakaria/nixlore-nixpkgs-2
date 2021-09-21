From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-workspaces: fix patchelf for liblttng-ust
Date: Tue, 21 Sep 2021 09:31:15 +0000
Message-ID: <138734.rc712865772@nixpkgs.nixlore.dev>
In-Reply-To: <138734.rc712573476@nixpkgs.nixlore.dev>
References: <138734@nixpkgs.nixlore.dev> <138734.rc712573476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138734#discussion_r712865772
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/aws-workspaces/default.nix b/pkgs/applications/networking/remote/aws-workspaces/default.nix
> @@ -45,6 +45,10 @@ stdenv.mkDerivation rec {
>      ${dpkg}/bin/dpkg -x $src $out
>    '';
>  
> +  preFixup = ''
> +    patchelf --replace-needed liblttng-ust.so.0 liblttng-ust.so $out/bin/libcoreclrtraceptprovider.so

[No](https://github.com/NixOS/nixpkgs/pull/136544#issuecomment-916709726).

If programs don't care about the version of liblttng-ust at all, they should use the unversioned library.  If they do care, but are compatible with the new version regardless, they should be updated to look for that version.  If an update isn't forthcoming, it should be the packages that need the hacks that have the hacks applied to them — if we were to put a version hack in the lttng-ust package, that would risk breaking entirely correct applications that know they're not compatible with the old version and specifically ask for the new one.
