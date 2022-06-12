From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sil-q: init at 1.5.0
Date: Sun, 12 Jun 2022 21:20:05 +0000
Message-ID: <177331.rc895234706@nixpkgs.nixlore.dev>
In-Reply-To: <177331.patch.312078319cfc@nixpkgs.nixlore.dev>
References: <177331@nixpkgs.nixlore.dev> <177331.patch.312078319cfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177331#discussion_r895234706
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sil-q/default.nix b/pkgs/games/sil-q/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    # Copy all the data files into place.
> +    cp -ar $1/* "$ANGBAND_PATH"
> +    # The copied files are not writable, make them so.
> +    chmod +w -R "$ANGBAND_PATH"
> +  '';
> +in stdenv.mkDerivation {
> +  pname = "sil-q";
> +  inherit version src;

```suggestion
  setup = writeScript "setup" ''
    mkdir -p "$ANGBAND_PATH"
    # Copy all the data files into place.
    cp -ar $1/* "$ANGBAND_PATH"
    # The copied files are not writable, make them so.
    chmod +w -R "$ANGBAND_PATH"
  '';
in stdenv.mkDerivation rec {
  pname = "sil-q";
  version = "1.5.0";

  src = fetchFromGitHub {
    owner = "sil-quirk";
    repo = "sil-q";
    rev = "v${version}";
    sha256 = "sha256-v/sWhPWF9cCKD8N0RHpwzChMM1t9G2yrMDmi1cZxdOs=";
  };
```
