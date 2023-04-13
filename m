From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gp-saml-gui: init at version 0.1
Date: Thu, 13 Apr 2023 13:25:09 +0000
Message-ID: <225888.rc1165518935@nixpkgs.nixlore.dev>
In-Reply-To: <225888.patch.106fdb05d9d9@nixpkgs.nixlore.dev>
References: <225888@nixpkgs.nixlore.dev> <225888.patch.106fdb05d9d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225888#discussion_r1165518935
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gp-saml-gui/default.nix b/pkgs/tools/networking/gp-saml-gui/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    rev = "f1fafba";
> +    sha256 = "sha256-7gIHShtpRhuYeADGz5EdhUcmnI7nUgtaHFYRS4uFvHI=";
> +  };
> +
> +  buildInputs = with pkgs;
> +    pkgs.lib.optional pkgs.stdenv.isLinux glib-networking;
> +
> +  nativeBuildInputs = [ wrapGAppsHook gobject-introspection pkgs.glib-networking ];

```suggestion
  nativeBuildInputs = [ wrapGAppsHook gobject-introspection glib-networking ];
```
