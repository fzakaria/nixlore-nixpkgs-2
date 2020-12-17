From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feeds: init at 0.16.1
Date: Thu, 17 Dec 2020 09:22:29 +0000
Message-ID: <92339.rc544933738@nixpkgs.nixlore.dev>
In-Reply-To: <92339.patch.35c588addba0@nixpkgs.nixlore.dev>
References: <92339@nixpkgs.nixlore.dev> <92339.patch.35c588addba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92339#discussion_r544933738
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/feeds/default.nix b/pkgs/applications/networking/feedreaders/feeds/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +, glib
> +, gtk3
> +, libhandy
> +, webkitgtk
> +, python3
> +}:
> +let
> +  listparser = import ./listparser.nix {

I think now it's impossible to override it in case it fails to build.. You should also be able to use `callPackage` instead which is a bit more versatile - you won't need `inherit lib python3;`. If we would like to not add it to `python-packages.nix`, we can put in the arguments list:

```nix
, listparser ? callPackage ./listparser.nix { }
```

And then inside the feeds expression, use `passthru = { inherit listparser; };` - this will expose it and allow it to be overridden in case it fails to build.
