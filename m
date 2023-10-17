From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coqPackages.deriving: 0.1.1 -> 0.2.0
Date: Tue, 17 Oct 2023 13:33:36 +0000
Message-ID: <258038.rc1362123655@nixpkgs.nixlore.dev>
In-Reply-To: <258038.patch.175688a60470@nixpkgs.nixlore.dev>
References: <258038@nixpkgs.nixlore.dev> <258038.patch.175688a60470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258038#discussion_r1362123655
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/deriving/default.nix b/pkgs/development/coq-modules/deriving/default.nix
> @@ -7,12 +7,14 @@ mkCoqDerivation {
> [...]
> +  defaultVersion = with lib.versions; lib.switch [coq.coq-version ssreflect.version] [
> +    { cases = [(range "8.17" "8.18") (isGe "2.0.0")] ; out = "0.2.0"; }
> +    { cases = [(range "8.11" "8.18") (isLe "2.0.0")] ; out = "0.1.1"; }
>    ] null;
>  
>    releaseRev = v: "v${v}";
>  
> +  release."0.2.0".sha256 = "sha256-t+4WMwzXvr/yxJ4jM9Ie9Mfv6yrKeJGgg4ltIxUOMLg=";

I finally got to test building this version of deriving and I got a mismatch in the provided hash:

```suggestion
  release."0.2.0".sha256 = "sha256-xPsuEayHstjF0PGFJZJ+5cm0oMUrpoGLXN23op97vjM=";
```
