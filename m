From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] programs.ssh.knownHosts.<name>.hostNames -> extraHostNames
Date: Wed, 19 Jan 2022 14:14:31 +0000
Message-ID: <155517.rc787785731@nixpkgs.nixlore.dev>
In-Reply-To: <155517.patch.552b80dc51d4@nixpkgs.nixlore.dev>
References: <155517@nixpkgs.nixlore.dev> <155517.patch.552b80dc51d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155517#discussion_r787785731
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -154,12 +154,21 @@ in
>              };
>              hostNames = mkOption {
>                type = types.listOf types.str;
> -              default = [];
> +              default = [ name ] ++ config.extraHostNames;

surprising that the manual built with this, this file should be docs-sandboxed :thinking: looks like submodule `config` arguments aren't restricted properly.
```suggestion
              default = [ name ] ++ config.extraHostNames;
              defaultText = literalExpression "[ ${name} ] ++ config.${options.extraHostNames}";
```
in the manpage this renders as:
```
Default: [ ‹name› ] ++ config.programs.ssh.knownHosts.<name>.extraHostNames
```
