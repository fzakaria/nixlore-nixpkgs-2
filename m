From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] curl: update build configuration
Date: Fri, 03 Dec 2021 18:26:00 +0000
Message-ID: <145610.rc762155485@nixpkgs.nixlore.dev>
In-Reply-To: <145610.patch.507301b3573d@nixpkgs.nixlore.dev>
References: <145610@nixpkgs.nixlore.dev> <145610.patch.507301b3573d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145610#discussion_r762155485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -39,6 +40,8 @@ assert gnutlsSupport -> gnutls != null;
>  assert gsaslSupport -> gsasl != null;
>  assert gssSupport -> libkrb5 != null;
>  assert http2Support -> nghttp2 != null;
> +assert http3Support -> nghttp3 != null;
> +assert http3Support -> ngtcp2 != null;

Those two lines do nothing because the inputs do not have ``? null``. We can always override curl with ``http3Support = false`` to not draw the libraries in which is preferred because it has less bug hiding potential.
