From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] use buildcatrust to generate trust stores
Date: Tue, 07 Sep 2021 13:17:45 +0000
Message-ID: <136777.rc703501442@nixpkgs.nixlore.dev>
In-Reply-To: <136777.patch.91e495708137@nixpkgs.nixlore.dev>
References: <136777@nixpkgs.nixlore.dev> <136777.patch.91e495708137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136777#discussion_r703501442
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/cacert/default.nix b/pkgs/data/misc/cacert/default.nix
> @@ -1,123 +1,211 @@
> [...]
> +# Used for tests only
>  , runCommand
>  , cacert
>  , openssl
>  }:
>  
> +# extraCertificates should be paths or strings.
> +assert lib.length (lib.filter (f: !(builtins.isPath f || builtins.isString f)) extraCertificates) == 0;

We probably want to allow results of `runCommand` or `writeText` as well?

```suggestion
assert lib.length (lib.filter (f: !(builtins.isPath f || builtins.isString f || lib.isDerivation f)) extraCertificates) == 0;
```
