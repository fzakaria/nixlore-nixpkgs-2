From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add LTS version of GnuPG and update libgcrypt to latest LTS version
Date: Sun, 16 Apr 2023 01:00:43 +0000
Message-ID: <226006.rc1167674274@nixpkgs.nixlore.dev>
In-Reply-To: <226006.patch.f35c2b0b921b@nixpkgs.nixlore.dev>
References: <226006@nixpkgs.nixlore.dev> <226006.patch.f35c2b0b921b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226006#discussion_r1167674274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/22.nix b/pkgs/tools/security/gnupg/22.nix
> @@ -0,0 +1,108 @@
> [...]
> +  configureFlags = [
> +    "--with-libgpg-error-prefix=${libgpg-error.dev}"
> +    "--with-libgcrypt-prefix=${libgcrypt.dev}"
> +    "--with-libassuan-prefix=${libassuan.dev}"
> +    "--with-ksba-prefix=${libksba.dev}"
> +    "--with-npth-prefix=${npth}"
> +  ]
> +  ++ lib.optional guiSupport "--with-pinentry-pgm=${pinentry}/${pinentryBinaryPath}"

```suggestion
  ++ lib.optional guiSupport "--with-pinentry-pgm=${pinentry}/${pinentry.binaryPath or "bin/pinentry"}"
```
