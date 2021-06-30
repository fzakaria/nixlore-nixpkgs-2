From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: virt-manager: enable aarch64-darwin
Date: Wed, 30 Jun 2021 23:56:52 +0000
Message-ID: <128767.rc661882855@nixpkgs.nixlore.dev>
In-Reply-To: <128767.patch.57a385e5c21e@nixpkgs.nixlore.dev>
References: <128767@nixpkgs.nixlore.dev> <128767.patch.57a385e5c21e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128767#discussion_r661882855
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spice-gtk/default.nix b/pkgs/development/libraries/spice-gtk/default.nix
> @@ -89,33 +92,36 @@ stdenv.mkDerivation rec {
> [...]
> +
>    mesonFlags = [
>      "-Dcelt051=disabled"
>      "-Dpulse=disabled" # is deprecated upstream
> +    "-Dpolkit=${if withPolkit then "enabled" else "disabled"}"
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    "-Dwebdav=disabled"
> +    "-Dusbredir=disabled"

```suggestion
    "-Dusbredir=disabled"
```
