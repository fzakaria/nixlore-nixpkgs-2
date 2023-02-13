From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Mon, 13 Feb 2023 09:45:29 +0000
Message-ID: <197547.rc1104214883@nixpkgs.nixlore.dev>
In-Reply-To: <197547.rc1101984436@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.rc1101984436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1104214883
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -342,28 +347,52 @@ rec {
> [...]
> +          if m._type or "module" == "module" then
> +            unifyModuleSyntax fallbackFile fallbackKey (applyModuleArgsIfFunction fallbackKey m args)
> +          else if m._type == "if" || m._type == "override" then
> +            loadModule args fallbackFile fallbackKey { config = m; }
> +          else
> +            throw (
> +              "Could not load a value as a module, because it is of type ${lib.strings.escapeNixString m._type}"
> +              + lib.optionalString (fallbackFile != null) ", in file ${toString fallbackFile}."

That's right. It can be `unknownModule` instead; improved it.
