From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coqPackages.deriving: 0.1.1 -> 0.2.0
Date: Tue, 17 Oct 2023 13:01:50 +0000
Message-ID: <258038.rc1362077185@nixpkgs.nixlore.dev>
In-Reply-To: <258038.rc1361996818@nixpkgs.nixlore.dev>
References: <258038@nixpkgs.nixlore.dev> <258038.rc1361996818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258038#discussion_r1362077185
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

The SSReflect version in our workflows (including for Coq 8.18) is still < 2, so our tests do not actually try building the new version. @CohenCyril should we do something to have the Coq Nix Toolbox also run tests for MathComp 2?
