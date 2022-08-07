From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobject-introspection: fix non-meson cross builds
Date: Sun, 07 Aug 2022 20:25:36 +0000
Message-ID: <185097.rc939718290@nixpkgs.nixlore.dev>
In-Reply-To: <185097.patch.267ef1f2dee1@nixpkgs.nixlore.dev>
References: <185097@nixpkgs.nixlore.dev> <185097.patch.267ef1f2dee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185097#discussion_r939718290
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/wrapper.nix b/pkgs/development/libraries/gobject-introspection/wrapper.nix
> @@ -18,23 +18,38 @@ in
> [...]
>        substituteAll "${./wrappers/g-ir-compiler.sh}" "$dev/bin/g-ir-compiler"
>        substituteAll "${./wrappers/g-ir-scanner.sh}" "$dev/bin/g-ir-scanner"
>        substituteAll "${./wrappers/g-ir-scanner-lddwrapper.sh}" "$dev/bin/g-ir-scanner-lddwrapper"
> +      substituteAll "${./wrappers/g-ir-scanner-qemuwrapper.sh}" "$dev/bin/g-ir-scanner-qemuwrapper"
>        chmod +x "$dev/bin/g-ir-compiler"
>        chmod +x "$dev/bin/g-ir-scanner"
>        chmod +x "$dev/bin/g-ir-scanner-lddwrapper"
> +      chmod +x "$dev/bin/g-ir-scanner-qemuwrapper"

```suggestion
      chmod +x $dev/bin/g-ir-*
```
