From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnupg23: add variant for beta 2.3.3
Date: Sat, 05 Jun 2021 14:26:04 +0000
Message-ID: <121083.rc645997038@nixpkgs.nixlore.dev>
In-Reply-To: <121083.rc636878088@nixpkgs.nixlore.dev>
References: <121083@nixpkgs.nixlore.dev> <121083.rc636878088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121083#discussion_r645997038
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

```
  --with-tss=TSS          use the specified TPM Software Stack (ibm, intel, or autodetect)
```

As far as I know `intel` refers to the [tpm2-tss](https://github.com/tpm2-software/tpm2-tss) library. I've not testet it on Ryzen yet, but will try to do that soon.
