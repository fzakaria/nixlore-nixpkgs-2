From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.galois: 0.0.32 -> 0.1.1
Date: Sat, 03 Sep 2022 13:45:22 +0000
Message-ID: <189497.rc962155845@nixpkgs.nixlore.dev>
In-Reply-To: <189497.patch.eb5b565bae5e@nixpkgs.nixlore.dev>
References: <189497@nixpkgs.nixlore.dev> <189497.patch.eb5b565bae5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189497#discussion_r962155845
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/galois/default.nix b/pkgs/development/python-modules/galois/default.nix
> @@ -11,18 +12,24 @@
> [...]
>      rev = "refs/tags/v${version}";
> -    sha256 = "sha256-+cxRLrfqk3N9pWKCVsTxruZwMYZ5dQyKJRnrb8y+ECM=";
> +    sha256 = "sha256-ekbebwsdGkINdOFI+LLdwTRBN6d8mlNmftkj5SNRKNI=";
>    };
>  
> +  SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +
> +  buildInputs = [

```suggestion
  nativeBuildInputs = [
```

buildInputs are runtime dependencies, nativeBuildInputs are build time dependencies.
