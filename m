From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coqPackages.mathcomp: 1.13.0 -> 1.14.0
Date: Thu, 27 Jan 2022 23:43:02 +0000
Message-ID: <157033.rc794091387@nixpkgs.nixlore.dev>
In-Reply-To: <157033.patch.a7aea02b42f0@nixpkgs.nixlore.dev>
References: <157033@nixpkgs.nixlore.dev> <157033.patch.a7aea02b42f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157033#discussion_r794091387
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/hierarchy-builder/default.nix b/pkgs/development/coq-modules/hierarchy-builder/default.nix
> @@ -5,10 +5,12 @@ with lib; let hb = mkCoqDerivation {
>    owner = "math-comp";
>    inherit version;
>    defaultVersion = with versions; switch coq.coq-version [
> +    { case = range "8.15" "8.15"; out = "1.2.1"; }

I'm wondering if an upper bound is necessary, @gares WDYT?
