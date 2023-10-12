From: "ineol" <ineol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.stdpp: 1.8 -> 1.9, coqPackages.iris: 4.0 -> 4.1
Date: Thu, 12 Oct 2023 13:41:52 +0000
Message-ID: <260683.rc1356846977@nixpkgs.nixlore.dev>
In-Reply-To: <260683.rc1356829784@nixpkgs.nixlore.dev>
References: <260683@nixpkgs.nixlore.dev> <260683.rc1356829784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260683#discussion_r1356846977
X-GitHub-Login: ineol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/iris/default.nix b/pkgs/development/coq-modules/iris/default.nix
> @@ -6,11 +6,13 @@ mkCoqDerivation rec {
>    owner = "iris";
>    inherit version;
>    defaultVersion = with lib.versions; lib.switch coq.coq-version [
> +    { case = range "8.17" "8.18"; out = "4.1.0"; }

I changed from 8.17 to 8.16 as this is what the Iris authors claim to support in the announcement email, if that's okay
