From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: 2.2.40 -> 2.3.4
Date: Thu, 04 Nov 2021 23:10:05 +0000
Message-ID: <143689.rc743263913@nixpkgs.nixlore.dev>
In-Reply-To: <143689.rc743257951@nixpkgs.nixlore.dev>
References: <143689@nixpkgs.nixlore.dev> <143689.rc743257951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143689#discussion_r743263913
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -1,22 +1,14 @@
> -{ lib, python3, groff, less, fetchFromGitHub, fetchpatch }:
> +{ lib, python3, groff, less, fetchFromGitHub }:
>  let
>    py = python3.override {
>      packageOverrides = self: super: {
> -      awscrt = super.awscrt.overridePythonAttrs (oldAttrs: rec {

With this it builds for me:

```nix
      awscrt = super.awscrt.overridePythonAttrs (oldAttrs: rec {
        version = "0.12.4";
        src = self.fetchPypi {
          inherit (oldAttrs) pname;
          inherit version;
          sha256 = "sha256:1cmfkcv2zzirxsb989vx1hvna9nv24pghcvypl0zaxsjphv97mka";
        };
      });
```
