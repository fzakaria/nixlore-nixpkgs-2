From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: add basic provisioning
Date: Fri, 08 Sep 2023 12:54:27 +0000
Message-ID: <251598.rc1319835333@nixpkgs.nixlore.dev>
In-Reply-To: <251598.rc1319562943@nixpkgs.nixlore.dev>
References: <251598@nixpkgs.nixlore.dev> <251598.rc1319562943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251598#discussion_r1319835333
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -62,41 +98,378 @@ let
> [...]
> +                  fi
> +                  kanidm-idm person update ${escapeShellArg name} ${escapeShellArgs updateArgs}
> +                ''
> +                + flip concatMapStrings personSubmod.config.groups (group: ''
> +                  kanidm-idm group add-members ${escapeShellArg group} ${escapeShellArg name}
> +                '')
> +              else ''
> +                if person_exists ${escapeShellArg name}; then

> Ok. But why is fully declarative that much harder?

I didn't say hard. But tedious and prone to breakage. Something I'd rather do properly.

> We could have an option like `mutableUsers`? Fully declarative by default, opt-out to Ansible style declarativeness if desired, or no provisioning at all (upstream preferred way)?

Yeah something like that. I'll think about this more once the upstream API is stable enough.

> Btw, I realize that https://github.com/glauth/glauth might be more aligned with "fully declarative" configuration. But kanidm seems so nice :-)

I don't know it, but it seems very limited compared to what kanidm can do.
