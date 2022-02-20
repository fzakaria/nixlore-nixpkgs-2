From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Sun, 20 Feb 2022 20:16:18 +0000
Message-ID: <160346.rc810678758@nixpkgs.nixlore.dev>
In-Reply-To: <160346.rc810664896@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev> <160346.rc810664896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#discussion_r810678758
X-GitHub-Login: graham33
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

Just so I understand, is the intention here to ensure that dependencies of custom components are resolved via the home assistant package overrides?
