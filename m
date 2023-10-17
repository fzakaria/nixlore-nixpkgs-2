From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] owncloud-client: 4.2.0 -> 5.0.0
Date: Tue, 17 Oct 2023 09:39:33 +0000
Message-ID: <259634.rc1361821944@nixpkgs.nixlore.dev>
In-Reply-To: <259634.rc1361076269@nixpkgs.nixlore.dev>
References: <259634@nixpkgs.nixlore.dev> <259634.rc1361076269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259634#discussion_r1361821944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/owncloud-client/libre-graph-api-cpp-qt-client.nix b/pkgs/applications/networking/owncloud-client/libre-graph-api-cpp-qt-client.nix
> @@ -19,17 +18,9 @@ stdenv.mkDerivation rec {
> [...]
> -  nativeBuildInputs = [ cmake wrapQtAppsHook ];
> +  nativeBuildInputs = [ cmake ];
>    buildInputs = [ qtbase ];
>  
> +  dontWrapQtApps = true;
>    cmakeFlags = [  ];
> -
> -  meta = with lib; {

Yes, meta is very relevant and everything that uses mkDerivation should have meta.
