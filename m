From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyabc: pin wxPython
Date: Mon, 07 Aug 2023 09:05:25 +0000
Message-ID: <243787.rc1285589171@nixpkgs.nixlore.dev>
In-Reply-To: <243787.rc1285476219@nixpkgs.nixlore.dev>
References: <243787@nixpkgs.nixlore.dev> <243787.rc1285476219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243787#discussion_r1285589171
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/easyabc/default.nix b/pkgs/applications/audio/easyabc/default.nix
> @@ -1,7 +1,22 @@
> [...]
>  
> -# requires python39 due to https://stackoverflow.com/a/71902541 https://github.com/jwdj/EasyABC/issues/52
> -python39.pkgs.buildPythonApplication {
> +let
> +  # requires python39 due to https://stackoverflow.com/a/71902541 https://github.com/jwdj/EasyABC/issues/52
> +  python = python39.override {
> +    packageOverrides = self: super: {
> +      # currently broken with 4.2.1

without this packageOverrides will use python where wxPython was not overwritten for other dependencies and will result in multiple wxPython versions being imported
