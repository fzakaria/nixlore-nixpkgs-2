From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beyond-identity: init at 2.45.0-0
Date: Tue, 30 Nov 2021 19:00:02 +0000
Message-ID: <146068.rc759575486@nixpkgs.nixlore.dev>
In-Reply-To: <146068.patch.fa93595ccb7c@nixpkgs.nixlore.dev>
References: <146068@nixpkgs.nixlore.dev> <146068.patch.fa93595ccb7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146068#discussion_r759575486
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/beyond-identity/default.nix b/pkgs/tools/security/beyond-identity/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +    gtk3 gnome.gnome-keyring
> +    polkit polkit_gnome
> +  ]);
> +in let beyond-identity = stdenv.mkDerivation {
> +  pname = name;
> +
> +  inherit version;
> +  inherit src;

```suggestion
  inherit pname  version src;
```
We would also need to adjust this and the inherits can be combined.
