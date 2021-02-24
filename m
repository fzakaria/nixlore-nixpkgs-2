From: "akshatagarwl" <akshatagarwl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rnp: init at 0.14.0-gffcfb63
Date: Wed, 24 Feb 2021 13:45:10 +0000
Message-ID: <114238.rc581969755@nixpkgs.nixlore.dev>
In-Reply-To: <114238.patch.73e8ab286876@nixpkgs.nixlore.dev>
References: <114238@nixpkgs.nixlore.dev> <114238.patch.73e8ab286876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114238#discussion_r581969755
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rnp/default.nix b/pkgs/tools/security/rnp/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +in
> +stdenv.mkDerivation rec {
> +  inherit name;
> +
> +  src = fetchurl {
> +    url = "https://github.com/rnpgp/rnp/archive/v${version}.zip";
> +    sha256 = "0smlr8h13mrn21zhwab49idlb5xz6b6qwsr84asnz2lpx754sfcr";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "rnpgp";
    repo = "rnp";
    rev = "v${version}"; 
    sha256 = "0smlr8h13mrn21zhwab49idlb5xz6b6qwsr84asnz2lpx754sfcr"; 
  };
```
