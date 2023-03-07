From: "louisblin" <louisblin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyspnego: 0.1.6 -> 0.2.0
Date: Tue, 07 Mar 2023 00:46:45 +0000
Message-ID: <138922.rc1127215122@nixpkgs.nixlore.dev>
In-Reply-To: <138922.patch.cf8ce8f269d2@nixpkgs.nixlore.dev>
References: <138922@nixpkgs.nixlore.dev> <138922.patch.cf8ce8f269d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138922#discussion_r1127215122
X-GitHub-Login: louisblin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyspnego/default.nix b/pkgs/development/python-modules/pyspnego/default.nix
> @@ -10,18 +13,22 @@
> [...]
> -    sha256 = "0pfh2x0539f0k2qi2pbjm64b2fqp64c63xxpinvg1yfaw915kgpb";
> +    sha256 = "sha256-puv9aq53NbjSuN561XFou404N9pIxvvMjZMgnNx3SjM=";
>    };
>  
>    propagatedBuildInputs = [
>      cryptography
> +    gssapi
> +    krb5

Is that right? `v0.2.0` added a dependency on the [`krb5` package in Pypi](https://github.com/jborean93/pyspnego/pull/14/files#diff-1a65d81b53483e58dc031cc4e50b94598ace0dcdf48b2aa7457aa685a1cf8edf), which is separate from the [kerberos library](https://search.nixos.org/packages?channel=unstable&show=krb5&from=0&size=50&buckets=%7B%22package_attr_set%22%3A%5B%5D%2C%22package_license_set%22%3A%5B%5D%2C%22package_maintainers_set%22%3A%5B%5D%2C%22package_platforms%22%3A%5B%5D%7D&sort=relevance&type=packages&query=krb5) that is used here.

The correct python dependency should be this one, and it's not packaged yet:
https://github.com/jborean93/pykrb5

@fabaff: do you agree or am I missing something?
