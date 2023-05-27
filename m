From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gnupg: add systemd configuration
Date: Sat, 27 May 2023 16:06:23 +0000
Message-ID: <231108.rc1208049977@nixpkgs.nixlore.dev>
In-Reply-To: <231108.patch.8ea644997f7d@nixpkgs.nixlore.dev>
References: <231108@nixpkgs.nixlore.dev> <231108.patch.8ea644997f7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231108#discussion_r1208049977
X-GitHub-Login: rnhmjoj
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

I would really avoid this now that we can: setting the pinentry program for the systemd service only has been a constant source of pain for a number of users. See all the issues we have about pinentry[1] [2] [3] [4].
Upstream also said `--pinentry-program` is only meant for testing: you should set the path from the gnupg configuration file.

If you want to preserve the systemd units, thats ok, but at least make an option to enable them.

[1]: https://discourse.nixos.org/t/cant-make-gpg-agent-work-with-ssh-on-a-non-gui-system/24750
[2]: https://discourse.nixos.org/t/cant-get-gnupg-to-work-no-pinentry/15373
[3]: https://github.com/NixOS/nixpkgs/issues/35464
[4]: https://github.com/NixOS/nixpkgs/issues/210375
