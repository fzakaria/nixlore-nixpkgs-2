From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-static: Add static dependencies to LDFLAGS
Date: Mon, 18 Jan 2021 18:36:43 +0000
Message-ID: <103443.rc559742864@nixpkgs.nixlore.dev>
In-Reply-To: <103443.patch.b5c265e19529@nixpkgs.nixlore.dev>
References: <103443@nixpkgs.nixlore.dev> <103443.patch.b5c265e19529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103443#discussion_r559742864
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
> @@ -21,6 +25,10 @@ assert
>  
>  assert enableSystemd -> systemd != null;
>  
> +assert
> +  stdenv.hostPlatform.isStatic ->
> +    libX11 != null && libxcb != null && libXau != null && libXdmcp != null;
> +

```suggestion
```

Please remove them from buildInputs when compiling statically.
