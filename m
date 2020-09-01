From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Xtreme-Download-Manager: init at 7.2.11
Date: Tue, 01 Sep 2020 13:45:10 +0000
Message-ID: <96861.rc481148832@nixpkgs.nixlore.dev>
In-Reply-To: <96861.patch.b0ec1de8f647@nixpkgs.nixlore.dev>
References: <96861@nixpkgs.nixlore.dev> <96861.patch.b0ec1de8f647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96861#discussion_r481148832
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/xtreme-download-manager/default.nix b/pkgs/applications/networking/xtreme-download-manager/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    rev = "7.2.11";
> +    sha256 = "1p2mzaaig7fxk3gsk7r5shl1hijfz6bjlhmkqxgipywr1q1f67fb"; 
> +  };
> +in stdenv.mkDerivation rec {
> +  pname = "xtreme-download-manager";
> +  version = "7.2.11";
> +  name = "${pname}-${version}";
> +  src = source;

The `fetch*` calls are usually kept inside the derivation itself, no need to move them out into the `let` block. As a bonus, that'll let you reuse the `version` attribute inside the fetcher.
```suggestion
  src = fetchFromGitHub {
    owner = "subhra74";
    repo = "xdm";
    rev = version;
    sha256 = "1p2mzaaig7fxk3gsk7r5shl1hijfz6bjlhmkqxgipywr1q1f67fb";
  };
```
