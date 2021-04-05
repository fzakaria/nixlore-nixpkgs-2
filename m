From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.recoll: init
Date: Mon, 05 Apr 2021 15:06:25 +0000
Message-ID: <118574.rc607140404@nixpkgs.nixlore.dev>
In-Reply-To: <118574.patch.af9ea7040c52@nixpkgs.nixlore.dev>
References: <118574@nixpkgs.nixlore.dev> <118574.patch.af9ea7040c52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118574#discussion_r607140404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/search/recoll/default.nix b/pkgs/applications/search/recoll/default.nix
> @@ -48,10 +48,12 @@ mkDerivation rec {
>      ++ lib.optionals (!withGui) [ "--disable-qtgui" "--disable-x11mon" ]
>      ++ (if stdenv.isLinux then [ "--with-inotify" ] else [ "--without-inotify" ]);
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [
> +    file pkg-config python3Packages.setuptools which

```suggestion
    file pkg-config python3.pkgs.setuptools which
```
