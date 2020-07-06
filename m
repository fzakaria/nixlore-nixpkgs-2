From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Mon, 06 Jul 2020 11:22:47 +0000
Message-ID: <92106.rc450155175@nixpkgs.nixlore.dev>
In-Reply-To: <92106.rc449915484@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev> <92106.rc449915484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#discussion_r450155175
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -100,51 +101,113 @@ in
> [...]
> +          Useful to merge a file which is better kept out of the Nix store
> +          because it contains sensible data like <literal>rpc-password</literal>.
> +        '';
> +        default = "/dev/null";
> +        example = "/var/lib/secrets/transmission/settings.json";
> +      };
> +
> +      enableSandbox = mkOption {

Citation for removing `enableSandbox` before next stable release: https://github.com/NixOS/nixpkgs/pull/85567#discussion_r423768923

@Ma27 if we add `enableSandbox` for this module, then why not for every other module? Who decides what `enableSandbox` means for a given module? How opinionated are we? Maybe we then start to need different ["levels" of sandboxing](https://github.com/NixOS/nixpkgs/pull/87661) adding another abstraction on NixOS, which in my opinion doesn't provide value. To clarify the "doesn't provide value" part of my last statement - utilizing `systemd` sandboxing features provides plenty of value, but arbitrarily choosing which sandboxing features and hiding it behind an `enableSandboxing` option makes this incredibly inconsistent and confusing for the user.

What should we do, at least in my opinion? Definitely apply every and all sandboxing option which has no negative impact to any conceivable workflow of a module. I see we have `NoNewPrivileges = true;` unconditionally set, which is great because that is an obvious benefit which won't conceivably impact any users, just protect their system. `PrivateDevices` and `PrivateTmp` are other great examples of sandboxing options which shouldn't impact users of `transmission` negatively. In fact most the options applied here, except `ProtectHome` seem entirely beneficial with no drawback. So what do we do for `ProtectHome`? I would say it is largely beneficial to apply that, so we should apply it and document that so the user knows.

Anyways... this is all just **my** opinion. As always, feel free to ignore :man_shrugging:
