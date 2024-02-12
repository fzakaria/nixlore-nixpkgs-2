From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Mon, 12 Feb 2024 02:18:38 +0000
Message-ID: <216245.c1937989483@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1937989483
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey the pam.nix file needs to be updated again! Some changes to it from upstream made it break and impossible to compile with howdy enabled!
```
error:
       … while calling the 'head' builtin

         at /nix/store/599wy5snf00pn1apmsnzmiy0ysdpds03-source/lib/attrsets.nix:960:11:

          959|         || pred here (elemAt values 1) (head values) then
          960|           head values
             |           ^
          961|         else

       … while evaluating the attribute 'value'

         at /nix/store/599wy5snf00pn1apmsnzmiy0ysdpds03-source/lib/modules.nix:809:9:

          808|     in warnDeprecation opt //
          809|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          810|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'usb' missing

       at /nix/store/7nzq5l42kgn77hf4li8gfpz4qb9p18dl-source/nixos/modules/security/pam.nix:209:19:

          208|       usbAuth = mkOption {
          209|         default = config.security.pam.usb.enable;
             |                   ^
          210|         defaultText = literalExpression "config.security.pam.usb.enable";
       Did you mean one of u2f or ussh?
┏━ 1 Errors:
 ⋮
┃        … while evaluating the attribute 'value'
┃
┃          at /nix/store/599wy5snf00pn1apmsnzmiy0ysdpds03-source/lib/modules.nix:809:9:
┃
┃           808|     in warnDeprecation opt //
┃           809|       { value = builtins.addErrorContext "while evaluating the option `${showOption …
┃              |         ^
┃           810|         inherit (res.defsFinal') highestPrio;
┃
┃        (stack trace truncated; use '--show-trace' to show the full trace)
┃
┃        error: attribute 'usb' missing
┃
┃        at /nix/store/7nzq5l42kgn77hf4li8gfpz4qb9p18dl-source/nixos/modules/security/pam.nix:209:19:
┃
┃           208|       usbAuth = mkOption {
┃           209|         default = config.security.pam.usb.enable;
┃              |                   ^
┃           210|         defaultText = literalExpression "config.security.pam.usb.enable";
┃        Did you mean one of u2f or ussh?
```
