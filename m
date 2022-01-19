From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] programs.ssh.knownHosts.<name>.hostNames -> extraHostNames
Date: Wed, 19 Jan 2022 14:15:08 +0000
Message-ID: <155517.rc787786308@nixpkgs.nixlore.dev>
In-Reply-To: <155517.patch.552b80dc51d4@nixpkgs.nixlore.dev>
References: <155517@nixpkgs.nixlore.dev> <155517.patch.552b80dc51d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155517#discussion_r787786308
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -142,7 +142,7 @@ in
>  
>        knownHosts = mkOption {
>          default = {};
> -        type = types.attrsOf (types.submodule ({ name, ... }: {
> +        type = types.attrsOf (types.submodule ({ name, config, ... }: {

for defaultText:
```suggestion
        type = types.attrsOf (types.submodule ({ name, config, options, ... }: {
```
