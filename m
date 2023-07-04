From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin-builder: use port 31022 by default
Date: Tue, 04 Jul 2023 10:54:02 +0000
Message-ID: <236389.rc1251864303@nixpkgs.nixlore.dev>
In-Reply-To: <236389@nixpkgs.nixlore.dev>
References: <236389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236389#discussion_r1251864303
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -351,6 +351,7 @@ mapAliases ({
>    dart_dev = throw "Non-stable versions of Dart have been removed"; # Added 2020-01-15
>    dart_old = throw "Non-stable versions of Dart have been removed"; # Added 2020-01-15
>    dart_stable = dart; # Added 2020-01-15
> +  darwin.builder = throw "'darwin.builder' has been renamed to 'darwin.linux-builder' and requires a migration: https://nixos.org/manual/nixpkgs/unstable/#sec-darwin-builder";

@roberth any suggestions on how to write this alias? This fails with:

```
error:
       … while evaluating the attribute 'darwin.overrideScope'

         at /nix/store/2l7lgxsidza81llpq5imhxf3a7cdk1zl-source/pkgs/stdenv/darwin/default.nix:651:9:

          650|
          651|         darwin = super.darwin.overrideScope (_: _: {
             |         ^
          652|           inherit (darwin) dyld ICU Libsystem Csu libiconv rewrite-tbd;

       … while evaluating a branch condition

         at /nix/store/2l7lgxsidza81llpq5imhxf3a7cdk1zl-source/pkgs/top-level/aliases.nix:33:5:

           32|   removeDistribute = alias: with lib;
           33|     if isDerivation alias then
             |     ^
           34|       dontDistribute alias

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Alias darwin is still in all-packages.nix
```
