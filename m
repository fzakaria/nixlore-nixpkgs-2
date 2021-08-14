From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry: remove multiple outputs
Date: Sat, 14 Aug 2021 19:59:17 +0000
Message-ID: <133542.rc688985915@nixpkgs.nixlore.dev>
In-Reply-To: <133542.rc688077869@nixpkgs.nixlore.dev>
References: <133542@nixpkgs.nixlore.dev> <133542.rc688077869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133542#discussion_r688985915
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -1,103 +1,90 @@
> [...]
> -    platforms = platforms.all;
> -    longDescription = ''
> -      Pinentry provides a console and (optional) GTK and Qt GUIs allowing users
> -      to enter a passphrase when `gpg' or `gpg2' is run and needs it.
> -    '';
> -    maintainers = with maintainers; [ ttuegel fpletz ];
> -  };
> +{

> `buildPinentry` could be refactored into a "regular" package that takes its arguments from `callPackage`.
> 
> ```diff
> -  curses = buildPinentry "curses" [ "curses" "tty" ];
> +  curses = callPackage ./pinentry.nix { name = "curses"; flavors = [ "curses" "tty" ]; };
> ```
> 
> This makes the `name` and `flavors` overridable via `pinentry.override`.
> I suspect that what's `callPackages` now should become a plain `import`.

I agree with this direction. It should be simpler to just have one layer of callPackages done inside the all-packages.nix:
```nix
pinentry-curses = callPackages ../tools/security/pinentry {
  suffix = "curses"; flavors = [ "curses" "tty" ];
  libcap = if stdenv.isDarwin then null else libcap;
};
pinentry-foo = /* ... */;
pinentry-bar = /* ... */;
```
The `libcap` setting may repeat, and that's fine IMO.
