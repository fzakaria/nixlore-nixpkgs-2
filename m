From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comby: init at 1.5.1
Date: Sun, 23 May 2021 14:27:17 +0000
Message-ID: <123986.rc637554916@nixpkgs.nixlore.dev>
In-Reply-To: <123986.patch.6decbaa747c1@nixpkgs.nixlore.dev>
References: <123986@nixpkgs.nixlore.dev> <123986.patch.6decbaa747c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123986#discussion_r637554916
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mparser/pcre.nix b/pkgs/development/ocaml-modules/mparser/pcre.nix
> @@ -0,0 +1,18 @@
> +{ fetchFromGitHub, buildDunePackage, ocaml_pcre, mparser }:
> +
> +buildDunePackage rec {
> +  pname = "mparser-pcre";
> +  version = "1.3";

You can also reuse the version attr from mparser.

```suggestion
  inherit (mparser) version;
```
