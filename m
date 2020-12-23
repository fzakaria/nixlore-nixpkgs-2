From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.rdkit: init at 2020.09.3
Date: Wed, 23 Dec 2020 17:57:05 +0000
Message-ID: <107268.rc548093552@nixpkgs.nixlore.dev>
In-Reply-To: <107268.patch.8f1b6ae4519a@nixpkgs.nixlore.dev>
References: <107268@nixpkgs.nixlore.dev> <107268.patch.8f1b6ae4519a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107268#discussion_r548093552
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rdkit/default.nix b/pkgs/development/python-modules/rdkit/default.nix
> @@ -0,0 +1,138 @@
> [...]
> +  pname = "rdkit";
> +
> +  src = fetchFromGitHub {
> +    owner = pname;
> +    repo = pname;
> +    rev = "Release_2020_09_3";
> +    sha256 = "1k1wvzcd1yfx4nhz3iq2aaadzdk5w6sfcb4imhvm7pkbzij0nicx";
> +  };

Make updates easier
```suggestion
  src = let
    versionTag = stdenv.lib.replaceStrings ["."] ["_"] version;
  in fetchFromGitHub {
    owner = pname;
    repo = pname;
    rev = "Release_${versionTag}";
    sha256 = "1k1wvzcd1yfx4nhz3iq2aaadzdk5w6sfcb4imhvm7pkbzij0nicx";
  };
```
