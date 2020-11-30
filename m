From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/security/pam.nix: add enableSSHAgentAuthNoHome
Date: Mon, 30 Nov 2020 18:13:04 +0000
Message-ID: <102187.rc532800188@nixpkgs.nixlore.dev>
In-Reply-To: <102187.patch.adfc35701fba@nixpkgs.nixlore.dev>
References: <102187@nixpkgs.nixlore.dev> <102187.patch.adfc35701fba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102187#discussion_r532800188
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
> @@ -223,7 +223,7 @@ in
>  
>      environment.systemPackages = [ sudo ];
>  
> -    security.pam.services.sudo = { sshAgentAuth = true; };
> +    security.pam.services.sudo = lib.optionalAttrs config.security.pam.enableSSHAgentAuth { sshAgentAuth = true; };

I think it probably makes more sense to move this definition to the `pam.nix` module instead, then option definition and use is in the same file.
