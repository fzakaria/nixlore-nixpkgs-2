From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gnupg: add systemd configuration
Date: Thu, 15 Jun 2023 09:33:35 +0000
Message-ID: <231108.rc1230732711@nixpkgs.nixlore.dev>
In-Reply-To: <231108.rc1208049977@nixpkgs.nixlore.dev>
References: <231108@nixpkgs.nixlore.dev> <231108.rc1208049977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231108#discussion_r1230732711
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
> @@ -95,29 +95,101 @@ in
> [...]
> +        Description = "GnuPG cryptographic agent and passphrase cache";
> +        Documentation = "man:gpg-agent(1)";
> +        Requires = [ "gpg-agent.socket" ];
> +      };
> +      serviceConfig = {
> +        ExecStart = ''
> +          ${cfg.package}/bin/gpg-agent --supervised \
> +            --pinentry-program ${pkgs.pinentry.${cfg.agent.pinentryFlavor}}/bin/pinentry

We should probably add a changelog entry either way because this is most likely going to cause regressions and they are hard to debug with gnupg shit error messages ala doesn't work.
