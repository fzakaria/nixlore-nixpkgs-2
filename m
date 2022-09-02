From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ngtcp2-gnutls: init at 0.7.0 and use in knot-dns
Date: Fri, 02 Sep 2022 10:26:11 +0000
Message-ID: <188383.rc961532852@nixpkgs.nixlore.dev>
In-Reply-To: <188383.rc956786830@nixpkgs.nixlore.dev>
References: <188383@nixpkgs.nixlore.dev> <188383.rc956786830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188383#discussion_r961532852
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

The potential blowup in this comment is for the situation that got merged.  That is you maybe need (through different packages) ngtcp2 with both openssl and gnutls, in which case you get the core twice.  And the core is 0.3--0.4 MB.
