From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.spacy: 3.0.6 -> 3.1.3, python3Packages.thinc: 8.0.3 -> 8.0.10
Date: Mon, 27 Sep 2021 07:18:18 +0000
Message-ID: <139142.rc716420393@nixpkgs.nixlore.dev>
In-Reply-To: <139142.rc715154011@nixpkgs.nixlore.dev>
References: <139142@nixpkgs.nixlore.dev> <139142.rc715154011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139142#discussion_r716420393
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy-transformers/default.nix b/pkgs/development/python-modules/spacy-transformers/default.nix
> @@ -11,11 +12,13 @@
> [...]
> +  version = "1.0.6";
> +
> +  disabled = pythonOlder "3.6";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-AYshH2trMTgeSkAPRb6wRWpm4gA5FaKV2NJd+PhzAy4=";
> +    sha256 = "sha256-zkpSaiqb0wUTugmbeREVJyZzv5qxXXw4YFBpXzdSUXE=";

At some point `hash =` will become the standard (There is an open PR/issue for that as far as I remember) but till then `sha256 =` can be update by `nix-update` and doesn't need manual adjustments.
