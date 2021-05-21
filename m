From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnupg23: add variant for beta 2.3.3
Date: Fri, 21 May 2021 12:27:37 +0000
Message-ID: <121083.rc636878088@nixpkgs.nixlore.dev>
In-Reply-To: <121083.patch.4392b8163fae@nixpkgs.nixlore.dev>
References: <121083@nixpkgs.nixlore.dev> <121083.patch.4392b8163fae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121083#discussion_r636878088
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/23.nix b/pkgs/tools/security/gnupg/23.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +  pinentryBinaryPath = pinentry.binaryPath or "bin/pinentry";
> +  configureFlags = [
> +    "--with-libgpg-error-prefix=${libgpgerror.dev}"
> +    "--with-libgcrypt-prefix=${libgcrypt.dev}"
> +    "--with-libassuan-prefix=${libassuan.dev}"
> +    "--with-ksba-prefix=${libksba.dev}"
> +    "--with-npth-prefix=${npth}"

For tpm2 support

```suggestion
    "--with-npth-prefix=${npth}"
    "--with-tss=intel"
```
