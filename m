From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ngtcp2-gnutls: init at 0.7.0 and use in knot-dns
Date: Sun, 28 Aug 2022 22:58:30 +0000
Message-ID: <188383.rc956792787@nixpkgs.nixlore.dev>
In-Reply-To: <188383.rc956786830@nixpkgs.nixlore.dev>
References: <188383@nixpkgs.nixlore.dev> <188383.rc956786830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188383#discussion_r956792787
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ngtcp2/gnutls.nix b/pkgs/development/libraries/ngtcp2/gnutls.nix
> @@ -0,0 +1,51 @@
> [...]
> +  };
> +}
> +
> +/*
> +  Why split from ./default.nix?
> +
> +  ngtcp2 libs contain helpers to plug into various crypto libs (gnutls, patched openssl, ...).
> +  Building multiple of them while keeping closures separable would be relatively complicated.

You would need to put each of these into a separate output (and leaving the base lib in a third one) &ndash; and then patch paths in pkg-config and libtool files.  That is, if the closure blowup should be avoided.
