From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-workspaces: fix patchelf for liblttng-ust
Date: Mon, 20 Sep 2021 23:07:36 +0000
Message-ID: <138734.rc712573476@nixpkgs.nixlore.dev>
In-Reply-To: <138734.patch.3ce63d43b387@nixpkgs.nixlore.dev>
References: <138734@nixpkgs.nixlore.dev> <138734.patch.3ce63d43b387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138734#discussion_r712573476
X-GitHub-Login: SuperSandro2000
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

Why is the shared object under bin/?

Would it be a better idea to add a symlink for liblttng-ust.so to prevent further changes like this?
