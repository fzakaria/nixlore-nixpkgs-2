From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] use buildcatrust to generate trust stores
Date: Tue, 07 Sep 2021 13:22:10 +0000
Message-ID: <136777.rc703504957@nixpkgs.nixlore.dev>
In-Reply-To: <136777.patch.91e495708137@nixpkgs.nixlore.dev>
References: <136777@nixpkgs.nixlore.dev> <136777.patch.91e495708137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136777#discussion_r703504957
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/cacert/default.nix b/pkgs/data/misc/cacert/default.nix
> @@ -1,123 +1,211 @@
> [...]
> -    urls = [
> -      "https://salsa.debian.org/debian/ca-certificates/raw/debian/20170717/mozilla/certdata2pem.py"
> -      "https://git.launchpad.net/ubuntu/+source/ca-certificates/plain/mozilla/certdata2pem.py?id=47e49e1e0a8a1ca74deda27f88fe181191562957"
> -    ];
> -    sha256 = "1d4q27j1gss0186a5m8bs5dk786w07ccyq0qi6xmd2zr1a8q16wy";
> +  isPathIntoStore = f: builtins.isString f && lib.substring 0 (lib.stringLength builtins.storeDir) f == builtins.storeDir;
> +  extraCertificateFiles = lib.filter (f: builtins.isPath f || isPathIntoStore f) extraCertificates;
> +  extraCertificateStrings = lib.filter builtins.isString extraCertificates;

I think this needs something like this:

```suggestion
  extraCertificateStrings = lib.filter (f: builtins.isString f && !(lib.isStorePath f)) extraCertificates;
```

Otherwise we'll mistake values like `"${foo}/bar.crt` for certificate strings.
