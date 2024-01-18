From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 18 Jan 2024 20:16:17 +0000
Message-ID: <216245.c1899142978@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1899142978
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fufexan Hey the pam.nix file needs to be updated! There was a change made to it regarding krb5 and it completely breaks my flake when I update the flake to nixpkgs 842d9d80c.
```
┏━ 1 Errors:
 ⋮
┃        … while evaluating the attribute 'value'
┃
┃          at /nix/store/wcidiyklj0nrljlz5m3qlkvhv8f2ddv8-source/lib/modules.nix:809:9:
┃
┃           808|     in warnDeprecation opt //
┃           809|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
┃              |         ^
┃           810|         inherit (res.defsFinal') highestPrio;
┃
┃        (stack trace truncated; use '--show-trace' to show the full trace)
┃
┃        error: attribute 'enable' missing
┃
┃        at /nix/store/lswcnidnfwyy3ikfdvn2k33zdjjvyl2r-source/nixos/modules/security/pam.nix:1076:19:
┃
┃          1075|       enable = mkOption {
┃          1076|         default = config.krb5.enable;
┃              |                   ^
┃          1077|         defaultText = literalExpression "config.krb5.enable";
```
This particular line here: https://github.com/fufexan/nixpkgs/blob/6c4d8308df71d57f5a56f3037867355a3858be33/nixos/modules/security/pam.nix#L1076
