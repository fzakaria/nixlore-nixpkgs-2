From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.cffi: patch closures to work on M1 machines
Date: Sun, 21 Aug 2022 19:22:22 +0000
Message-ID: <187636.rc950889155@nixpkgs.nixlore.dev>
In-Reply-To: <187636.rc950888666@nixpkgs.nixlore.dev>
References: <187636@nixpkgs.nixlore.dev> <187636.rc950888666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187636#discussion_r950889155
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cffi/default.nix b/pkgs/development/python-modules/cffi/default.nix
> @@ -11,6 +11,44 @@ if isPyPy then null else buildPythonPackage rec {
>      sha256 = "sha256-1AC/uaN7E1ElPLQCZxzqfom97MKU6AFqcH9tHYrJNPk=";
>    };
>  
> +  patches = [
> +    #

Thank you for reviewing.

This part could be condensed to remove details:

```
# It uses a more sophisticated strategy for creating trampolines to support
# closures that works on Apple Silicon, while the simple approach that cffi
# falls back on does not, so this patch enables code that uses closures on
# M1 Macs again.
```

This part can be removed if we take care of unbreaking pyOpenSSL right after this:

```
# Notably, pyOpenSSL is impacted and will be fixed by this, reported in
#
#   https://github.com/pyca/pyopenssl/issues/873
```

Do you have any other suggestions? It's hard for me to evaluate what can be removed or condensed, because I am the original author and have thought about the details of this issue too much.
