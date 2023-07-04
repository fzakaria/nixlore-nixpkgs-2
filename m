From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passage: fix getopt path on darwin
Date: Tue, 04 Jul 2023 10:30:29 +0000
Message-ID: <241457.rc1251840187@nixpkgs.nixlore.dev>
In-Reply-To: <241457.patch.07f072968ca1@nixpkgs.nixlore.dev>
References: <241457@nixpkgs.nixlore.dev> <241457.patch.07f072968ca1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241457#discussion_r1251840187
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/passage/default.nix b/pkgs/tools/security/passage/default.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation {
>    patches = [
>      (substituteAll {
>        src = ./darwin-getopt-path.patch;
> -      GETOPT = "${getopt}/bin/getopt";
> +      inherit getopt;

```suggestion
      getopt = "${getopt}/bin/getopt";
```
