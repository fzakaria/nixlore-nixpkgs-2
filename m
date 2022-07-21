From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbfeeder: init at 1.0.8
Date: Thu, 21 Jul 2022 03:29:55 +0000
Message-ID: <180697.rc926220576@nixpkgs.nixlore.dev>
In-Reply-To: <180697.rc922613912@nixpkgs.nixlore.dev>
References: <180697@nixpkgs.nixlore.dev> <180697.rc922613912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180697#discussion_r926220576
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/rbfeeder/default.nix b/pkgs/applications/radio/rbfeeder/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "rbfeeder";
> +  version = "1.0.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "airnavsystems";
> +    repo = pname;
> +    rev = "17a5f65da1b9ca1a01c636eb728ea6db9010b708";

If the repo does not provide tagged snapshots, then it is impossible indeed.

It evokes another question: how do you know or infer this `version =  1.0.8` for this software?
Usually when using raw `rev`s, we put `version = unstable-YYYY-MM-DD` indicating the date the code was created.
