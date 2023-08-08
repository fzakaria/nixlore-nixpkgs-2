From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyabc: pin wxPython
Date: Tue, 08 Aug 2023 21:52:57 +0000
Message-ID: <243787.rc1287723152@nixpkgs.nixlore.dev>
In-Reply-To: <243787.rc1285597964@nixpkgs.nixlore.dev>
References: <243787@nixpkgs.nixlore.dev> <243787.rc1285597964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243787#discussion_r1287723152
X-GitHub-Login: kirillrdy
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

`wxPython_4_2 = super.wxPython_4_2.overrideAttrs` 

note: `super`
