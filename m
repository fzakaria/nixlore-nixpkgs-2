From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdu: enable tests and fix version output
Date: Thu, 18 Feb 2021 02:27:01 +0000
Message-ID: <113304.rc578082352@nixpkgs.nixlore.dev>
In-Reply-To: <113304.patch.1711e2afd8f3@nixpkgs.nixlore.dev>
References: <113304@nixpkgs.nixlore.dev> <113304.patch.1711e2afd8f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113304#discussion_r578082352
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/gdu/default.nix b/pkgs/tools/system/gdu/default.nix
> @@ -1,32 +1,41 @@
> [...]
> +
>    postInstall = ''
>      installManPage gdu.1
>    '';
>  
> -  # tests fail if the version is set
> -  doCheck = false;
> +  doCheck = !stdenv.isAarch64;

We can keep the test disabled for darwin.

```suggestion
  doCheck = !(stdenv.isAarch64 || stdenv.isDarwin);
```
