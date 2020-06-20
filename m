From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.spacy: fix build
Date: Sat, 20 Jun 2020 15:38:55 +0000
Message-ID: <91152.rc443139765@nixpkgs.nixlore.dev>
In-Reply-To: <91152.patch.e6b1c9b1b456@nixpkgs.nixlore.dev>
References: <91152@nixpkgs.nixlore.dev> <91152.patch.e6b1c9b1b456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91152#discussion_r443139765
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/thinc/default.nix b/pkgs/development/python-modules/thinc/default.nix
> @@ -58,10 +58,19 @@ buildPythonPackage rec {
>    # Cannot find cython modules.
>    doCheck = false;
> 
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "catalogue>=0.0.7,<1.1.0" "catalogue>=0.0.7,<2.1.0" \
> +      --replace "plac>=0.9.6,<1.2.0" "plac>=0.9.6,<1.3.0" \
> +      --replace "srsly>=0.0.6,<1.1.0" "srsly>=0.0.6,<2.1.0"

```suggestion
    substituteInPlace setup.py \
      --replace "catalogue>=0.0.7,<1.1.0" "catalogue>=0.0.7,<3.0" \
      --replace "plac>=0.9.6,<1.2.0" "plac>=0.9.6,<2.0" \
      --replace "srsly>=0.0.6,<1.1.0" "srsly>=0.0.6,<3.0"
```
