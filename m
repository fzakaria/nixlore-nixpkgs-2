From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] balena-cli: 16.7.6 -> 17.0.0; Build from source
Date: Thu, 31 Aug 2023 12:02:39 +0000
Message-ID: <252281.rc1311525155@nixpkgs.nixlore.dev>
In-Reply-To: <252281.patch.7afe4e3282a9@nixpkgs.nixlore.dev>
References: <252281@nixpkgs.nixlore.dev> <252281.patch.7afe4e3282a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252281#discussion_r1311525155
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/balena-cli/default.nix b/pkgs/tools/admin/balena-cli/default.nix
> @@ -1,94 +1,59 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    nodePackages.node-gyp
> +    python3
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    darwin.cctools
> +    # From some reason this is not included in stdenv of Darwin
> +    patchelf

```suggestion
```

Darwin binaries are in Mach-O format, not ELF, so `patchelf` should have no effect...?
