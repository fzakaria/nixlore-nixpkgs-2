From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feeds: init at 0.16.1
Date: Sun, 05 Jul 2020 15:15:03 +0000
Message-ID: <92339.rc449888498@nixpkgs.nixlore.dev>
In-Reply-To: <92339.patch.35c588addba0@nixpkgs.nixlore.dev>
References: <92339@nixpkgs.nixlore.dev> <92339.patch.35c588addba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92339#discussion_r449888498
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/feeds/default.nix b/pkgs/applications/networking/feedreaders/feeds/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +    sha256 = "0zq45arw0jnx4zq11bg5q8j7cmwh6bqv15xhpdid2fnwrs4x2m8r";
> +  };
> +
> +  format = "other";
> +
> +  nativeBuildInputs = [
> +    appstream
> +    gobject-introspection

```suggestion

    glib # for glib-compile-schemas
    gobject-introspection
```

glib is needed at build time as well: https://gitlab.gnome.org/World/gfeeds/-/blob/d8bd1edb496cb9c397094278527a58bd759460ac/meson_post_install.py#L14
