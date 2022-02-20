From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Sun, 20 Feb 2022 18:22:08 +0000
Message-ID: <160346.rc810664896@nixpkgs.nixlore.dev>
In-Reply-To: <160346.patch.d4914b6d157c@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev> <160346.patch.d4914b6d157c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#discussion_r810664896
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -302,6 +305,8 @@ in python.pkgs.buildPythonApplication rec {
>        getPackages
>        python
>        supportedComponentsWithTests;
> +    customComponents = lib.recurseIntoAttrs (callPackage ./custom-components {});
> +    lovelaceModules = lib.recurseIntoAttrs (callPackage ./lovelace-modules {});

@piegamesde Your idea was to create `home-assistantPackages` instead, can you elaborate how that would benefit us?

Edit: Oh well. Here's what I'm thinking we could do:

- Make `home-assistant` the package set
- Move the actual home-assistant package to `home-assistant.core`
  - along with `home-assistant.cli` and `home-assistant.appdaemon`
- have `home-assistant.customComponents` and `home-assistant.lovelaceModules` to further recurse into these package sets.

The biggest breaking change would be, that `home-assistant` would be the name of the package set and everyone would need to update that though.
