From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Thu, 27 Apr 2023 18:42:29 +0000
Message-ID: <197547.rc1179554688@nixpkgs.nixlore.dev>
In-Reply-To: <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1179554688
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -336,38 +310,64 @@ rec {
> [...]
> +            unifyModuleSyntax fallbackFile fallbackKey m
> +          else if m._type == "if" || m._type == "override" then
> +            loadModule args fallbackFile fallbackKey { config = m; }
> +          else
> +            throw (
> +              "Could not load a value as a module, because it is of type ${lib.strings.escapeNixString m._type}"
> +              + lib.optionalString (fallbackFile != unknownModule) ", in file ${toString fallbackFile}."
> +              + lib.optionalString (m._type == "configuration") "If you do intend to import this configuration, please only import the modules that make up the configuration. You may have to create a `let` binding, file or attribute to give yourself access to the relevant modules.\nWhile loading a configuration into the module system is a very sensible idea, it can not be done cleanly in practice."

```suggestion
              + lib.optionalString (m._type == "configuration") " If you do intend to import this configuration, please only import the modules that make up the configuration. You may have to create a `let` binding, file or attribute to give yourself access to the relevant modules.\nWhile loading a configuration into the module system is a very sensible idea, it can not be done cleanly in practice."
```
