From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heisenbridge: override to mautrix 0.16.x
Date: Thu, 28 Jul 2022 23:20:57 +0000
Message-ID: <183509.rc932749219@nixpkgs.nixlore.dev>
In-Reply-To: <183509.patch.11fc0df709d9@nixpkgs.nixlore.dev>
References: <183509@nixpkgs.nixlore.dev> <183509.patch.11fc0df709d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183509#discussion_r932749219
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/heisenbridge/default.nix b/pkgs/servers/heisenbridge/default.nix
> @@ -1,5 +1,20 @@
>  { lib, fetchFromGitHub, fetchpatch, python3 }:
> -python3.pkgs.buildPythonApplication rec {
> +
> +let
> +  python = python3.override {
> +    packageOverrides = self: super: {
> +      mautrix_0_16 = self.mautrix.overridePythonAttrs (oldAttrs: rec {

```suggestion
      mautrix = self.mautrix.overridePythonAttrs (oldAttrs: rec {
```

You can keep the name and simplify the patch.
