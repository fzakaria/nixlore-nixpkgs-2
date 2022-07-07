From: "giacomocariello" <giacomocariello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl_3: 3.0.4 -> 3.0.5; openssl_1_1: 1.1.1p -> 1.1.1q
Date: Thu, 07 Jul 2022 10:21:46 +0000
Message-ID: <180281.c1177364733@nixpkgs.nixlore.dev>
In-Reply-To: <180281@nixpkgs.nixlore.dev>
References: <180281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180281#issuecomment-1177364733
X-GitHub-Login: giacomocariello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, openssl_3_0 is the default implementation for nginxStable, which is the default package for services.nginx, which is the default http server for a lot of other services.
in https://raw.githubusercontent.com/NixOS/nixpkgs/nixos-22.05/pkgs/top-level/all-packages.nix:
```
  nginxStable = callPackage ../servers/http/nginx/stable.nix {
    zlib = zlib-ng.override { withZlibCompat = true; };
    openssl = openssl_3_0;
    pcre = pcre2;
    withPerl = false;
    # We don't use `with` statement here on purpose!
    # See https://github.com/NixOS/nixpkgs/pull/10474#discussion_r42369334
    modules = [ nginxModules.rtmp nginxModules.dav nginxModules.moreheaders ];
  };
```
and I can confirm the previous patch wasn't backported either.
