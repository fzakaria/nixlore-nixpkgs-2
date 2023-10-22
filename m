From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: use libgcc from pkgsHostHost
Date: Sun, 22 Oct 2023 10:09:16 +0000
Message-ID: <259964.rc1367876058@nixpkgs.nixlore.dev>
In-Reply-To: <259964.patch.be6561ee4b60@nixpkgs.nixlore.dev>
References: <259964@nixpkgs.nixlore.dev> <259964.patch.be6561ee4b60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259964#discussion_r1367876058
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
> @@ -167,10 +168,9 @@ in
>  
>      passthru =
>        (previousAttrs.passthru or {})
> -      // lib.optionalAttrs (libgcc != null) {
> -        inherit libgcc;
> +      // lib.optionalAttrs (libgccHostHost != null) {
> +        libgcc = libgccHostHost;

```suggestion
      // lib.optionalAttrs (libgcc != null) {
        inherit libgcc;
```
