From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xiphos: 4.1.0 -> 4.2.1
Date: Thu, 13 Jan 2022 13:04:47 +0000
Message-ID: <154796.rc783938165@nixpkgs.nixlore.dev>
In-Reply-To: <154796.patch.869684264137@nixpkgs.nixlore.dev>
References: <154796@nixpkgs.nixlore.dev> <154796.patch.869684264137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154796#discussion_r783938165
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-2/platform/gtkhtml/4.x.nix b/pkgs/desktops/gnome-2/platform/gtkhtml/4.x.nix
> @@ -1,16 +1,30 @@
> [...]
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ intltool enchant isocodes ];
> +  buildInputs = [ intltool enchant isocodes autoreconfHook ];
> +
> +  patchFlags = [ "-p0" ];
> +
> +  patches = [
> +    # Enables enchant2 support for this library.

```suggestion
    # Enables enchant2 support.
```
