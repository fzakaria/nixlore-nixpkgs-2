From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-passwordsafe: init at 3.99.2
Date: Tue, 15 Sep 2020 14:47:03 +0000
Message-ID: <98044.rc488727994@nixpkgs.nixlore.dev>
In-Reply-To: <98044@nixpkgs.nixlore.dev>
References: <98044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98044#discussion_r488727994
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/passwordsafe/default.nix b/pkgs/applications/misc/passwordsafe/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  ] ++ [
> +    libhandy
> +    libpwquality
> +    gobject-introspection
> +  ];
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with stdenv.lib; {
    broken = stdenv.hostPlatform.isStatic # libpwquality doesn't provide bindings when static
```
