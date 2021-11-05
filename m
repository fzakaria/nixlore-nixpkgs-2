From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnupg23: add variant for beta 2.3.3
Date: Fri, 05 Nov 2021 14:26:56 +0000
Message-ID: <121083.rc743708177@nixpkgs.nixlore.dev>
In-Reply-To: <121083.patch.4392b8163fae@nixpkgs.nixlore.dev>
References: <121083@nixpkgs.nixlore.dev> <121083.patch.4392b8163fae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121083#discussion_r743708177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/23.nix b/pkgs/tools/security/gnupg/23.nix
> @@ -0,0 +1,103 @@
> [...]
> +  ] ++ optional guiSupport "--with-pinentry-pgm=${pinentry}/${pinentryBinaryPath}"
> +  ++ optional (tpm2-tss != null) "--with-tss=intel";
> +
> +  postInstall = if enableMinimal
> +  then ''
> +    rm -r $out/{libexec,sbin,share}
> +    for f in `find $out/bin -type f -not -name gpg`
> +    do

```suggestion
    for f in $(find $out/bin -type f -not -name gpg); do
```
