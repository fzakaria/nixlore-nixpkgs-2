From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monica: init at 4.0.0 & nixos-module
Date: Sat, 01 Apr 2023 23:04:16 +0000
Message-ID: <224212.rc1155206743@nixpkgs.nixlore.dev>
In-Reply-To: <224212.patch.33a7f368b40c@nixpkgs.nixlore.dev>
References: <224212@nixpkgs.nixlore.dev> <224212.patch.33a7f368b40c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224212#discussion_r1155206743
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/monica.nix b/nixos/tests/web-apps/monica.nix
> @@ -0,0 +1,33 @@
> +import ../make-test-python.nix ({pkgs, ...}:
> +let
> +  cert = pkgs.runCommand "selfSignedCerts" { buildInputs = [ pkgs.openssl ]; } ''

```suggestion
  cert = pkgs.runCommand "selfSignedCerts" { nativeBuildInputs = [ pkgs.openssl ]; } ''
```
