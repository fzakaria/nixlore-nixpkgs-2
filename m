From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ngtcp2-gnutls: init at 0.7.0 and use in knot-dns
Date: Fri, 02 Sep 2022 10:23:33 +0000
Message-ID: <188383.rc961530776@nixpkgs.nixlore.dev>
In-Reply-To: <188383.rc956786830@nixpkgs.nixlore.dev>
References: <188383@nixpkgs.nixlore.dev> <188383.rc956786830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188383#discussion_r961530776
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

No, that's a different one.  The openssl fork takes a few megabytes and gnutls+deps also (and each additional crypto lib that you'd add).  Packages always want just one but they'd get all of them.
