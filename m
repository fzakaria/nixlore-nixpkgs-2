From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] curl: update build configuration
Date: Fri, 03 Dec 2021 18:26:40 +0000
Message-ID: <145610.rc762155910@nixpkgs.nixlore.dev>
In-Reply-To: <145610.patch.507301b3573d@nixpkgs.nixlore.dev>
References: <145610@nixpkgs.nixlore.dev> <145610.patch.507301b3573d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145610#discussion_r762155910
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -84,6 +87,8 @@ stdenv.mkDerivation rec {
>      optional gsaslSupport gsasl ++
>      optional gssSupport libkrb5 ++
>      optional http2Support nghttp2 ++
> +    optional http3Support nghttp3 ++
> +    optional http3Support ngtcp2 ++

This should be combined into a single line to make clear that the feature requires both packages.

```
    optionals http3Support [ nghttp3 ngtcp2 ] ++
```
