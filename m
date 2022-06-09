From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] avahi: cleanup
Date: Thu, 09 Jun 2022 23:38:43 +0000
Message-ID: <173913.rc894039983@nixpkgs.nixlore.dev>
In-Reply-To: <173913.patch.eb31cd04f1ac@nixpkgs.nixlore.dev>
References: <173913@nixpkgs.nixlore.dev> <173913.patch.eb31cd04f1ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173913#discussion_r894039983
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/avahi/default.nix b/pkgs/development/libraries/avahi/default.nix
> @@ -26,45 +34,75 @@ stdenv.mkDerivation rec {
> [...]
> +
> +  configureFlags = [
> +    "--disable-gdbm"
> +    "--disable-mono"
> +    # Use non-deprecated path https://github.com/lathiat/avahi/pull/376
> +    "--with-dbus-sys=${placeholder "out"}/share/dbus-1/system.d"
> +    (lib.enableFeature gtk3Support "gtk3")
> +    (lib.enableFeature qt4Support "qt4")

```suggestion
```
