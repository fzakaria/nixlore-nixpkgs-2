From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] programs.ssh.knownHosts.<name>.hostNames -> extraHostNames
Date: Wed, 19 Jan 2022 14:09:34 +0000
Message-ID: <155517.rc787781036@nixpkgs.nixlore.dev>
In-Reply-To: <155517.patch.552b80dc51d4@nixpkgs.nixlore.dev>
References: <155517@nixpkgs.nixlore.dev> <155517.patch.552b80dc51d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155517#discussion_r787781036
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -275,6 +278,9 @@ in
>          message = "knownHost ${name} must contain either a publicKey or publicKeyFile";
>        });
>  
> +    warnings = mapAttrsToList (name: _: ''programs.ssh.knownHosts.${name}.hostNames is deprecated use programs.ssh.knownHosts.${name}.extraHostNames'')

little typo:
```suggestion
    warnings = mapAttrsToList (name: _: ''programs.ssh.knownHosts.${name}.hostNames is deprecated, use programs.ssh.knownHosts.${name}.extraHostNames'')
```
