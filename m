From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coqPackages.deriving: 0.1.1 -> 0.2.0
Date: Tue, 17 Oct 2023 11:56:28 +0000
Message-ID: <258038.rc1361996818@nixpkgs.nixlore.dev>
In-Reply-To: <258038.patch.175688a60470@nixpkgs.nixlore.dev>
References: <258038@nixpkgs.nixlore.dev> <258038.patch.175688a60470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258038#discussion_r1361996818
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/deriving/default.nix b/pkgs/development/coq-modules/deriving/default.nix
> @@ -7,12 +7,14 @@ mkCoqDerivation {
>    owner = "arthuraa";
>  
>    inherit version;
> -  defaultVersion = with lib.versions; lib.switch coq.coq-version [
> -    { case = range "8.11" "8.18"; out = "0.1.1"; }
> +  defaultVersion = with lib.versions; lib.switch [coq.coq-version ssreflect.version] [
> +    { case = [(range "8.17" "8.18") (isGe "2.0.0")] ; out = "0.2.0"; }
> +    { case = [(range "8.11" "8.18") (isLe "2.0.0")] ; out = "0.1.1"; }

If you use a list, you have to change `case` to `cases`. It's unfortunate that these errors are not caught automatically. I noticed because I tried opening a PR for testing on the Coq Nix Toolbox and it removed `deriving` from all CI workflows.

```suggestion
    { cases = [(range "8.17" "8.18") (isGe "2.0.0")] ; out = "0.2.0"; }
    { cases = [(range "8.11" "8.18") (isLe "2.0.0")] ; out = "0.1.1"; }
```
