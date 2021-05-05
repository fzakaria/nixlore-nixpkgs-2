From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update ledger-autosync
Date: Wed, 05 May 2021 21:09:49 +0000
Message-ID: <121655.rc626898927@nixpkgs.nixlore.dev>
In-Reply-To: <121655.patch.577e1c2c3fdc@nixpkgs.nixlore.dev>
References: <121655@nixpkgs.nixlore.dev> <121655.patch.577e1c2c3fdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121655#discussion_r626898927
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ledger-autosync/default.nix b/pkgs/applications/office/ledger-autosync/default.nix
> @@ -1,18 +1,45 @@
> [...]
>  
> -python3Packages.buildPythonApplication rec {
> +let
> +  # The newest changes haven't been released yet and ledger-autosync
> +  # depends on them
> +  # https://github.com/egh/ledger-autosync/commit/bd8ee3776b24685897d0b1a3eba310cee84d1b01
> +  ofxparse = python3Packages.ofxparse.overridePythonAttrs (oldAttrs: {
> +    version = "0.20-unstable-2020-02-05";

```suggestion
    version = "unstable-2020-02-05";
```
