From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noisetorch: Add noisetorch to systemPackages with programs.noisetorch enable
Date: Thu, 04 Aug 2022 06:17:54 +0000
Message-ID: <184027.c1204809184@nixpkgs.nixlore.dev>
In-Reply-To: <184027@nixpkgs.nixlore.dev>
References: <184027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184027#issuecomment-1204809184
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Havent thought about it yet, and as i neither had issues with it on my own system and as other modules also do this. i hadnt thought that it could result in a problem (hadnt thought about).
One example which does exactly the same is the [iftop](https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/nixos/modules/programs/iftop.nix) package.

How would be the right approach here? As the desktop item is from the package (currently still missing, there is another pr open to fix that), and i dont see any option to properly override that, so that the wrapper gets picked up.
Do you have an example where its done the right way?

the wrapper does not have any output which can be linked sadly.
```
nix-repl> nixosConfigurations.pointalpha.config.security.wrappers.noisetorch         
{ capabilities = "cap_sys_resource=+ep"; group = "root"; owner = "root"; permissions = "u+rx,g+x,o+x"; program = "noisetorch"; setgid = false; setuid = false; source = "/nix/store/am70cik576cvxx04fa3zggy14pzns0gk-NoiseTorch-0.12.2/bin/noisetorch"; }
```
