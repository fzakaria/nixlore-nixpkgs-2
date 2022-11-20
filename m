From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update watchman (and create all the packages it now depends on)
Date: Sun, 20 Nov 2022 07:46:59 +0000
Message-ID: <181787.rc1027241555@nixpkgs.nixlore.dev>
In-Reply-To: <181787.patch.4e9c02bcc709@nixpkgs.nixlore.dev>
References: <181787@nixpkgs.nixlore.dev> <181787.patch.4e9c02bcc709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181787#discussion_r1027241555
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/watchman/default.nix b/pkgs/development/tools/watchman/default.nix
> @@ -1,46 +1,86 @@
> [...]
>  
> -  nativeBuildInputs = [ autoconf automake pkg-config libtool ];
> -  buildInputs = [ pcre openssl ]
> -    ++ lib.optionals withApple [ CoreServices ];
> +  cmakeFlags = [
> +    "-DBUILD_SHARED_LIBS=ON"
> +    "-DENABLE_EDEN_SUPPORT=NO"
> +    "-DWATCHMAN_STATE_DIR=/tmp/watchman-state"

```suggestion
    "-DWATCHMAN_STATE_DIR=/run/watchman"
```
