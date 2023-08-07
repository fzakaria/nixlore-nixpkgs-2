From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyabc: pin wxPython
Date: Mon, 07 Aug 2023 09:13:07 +0000
Message-ID: <243787.rc1285597964@nixpkgs.nixlore.dev>
In-Reply-To: <243787.patch.6857e5dff352@nixpkgs.nixlore.dev>
References: <243787@nixpkgs.nixlore.dev> <243787.patch.6857e5dff352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243787#discussion_r1285597964
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/easyabc/default.nix b/pkgs/applications/audio/easyabc/default.nix
> @@ -1,7 +1,22 @@
> [...]
> -python39.pkgs.buildPythonApplication {
> +let
> +  # requires python39 due to https://stackoverflow.com/a/71902541 https://github.com/jwdj/EasyABC/issues/52
> +  python = python39.override {
> +    packageOverrides = self: super: {
> +      # currently broken with 4.2.1
> +      # https://github.com/jwdj/EasyABC/issues/75
> +      wxPython = self.wxPython_4_2.overrideAttrs (args: rec {

```suggestion
      wxPython_4_2 = self.wxPython_4_2.overrideAttrs (args: rec {
```
