From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: add basic provisioning
Date: Fri, 08 Sep 2023 10:46:41 +0000
Message-ID: <251598.rc1319695377@nixpkgs.nixlore.dev>
In-Reply-To: <251598.rc1319562943@nixpkgs.nixlore.dev>
References: <251598@nixpkgs.nixlore.dev> <251598.rc1319562943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251598#discussion_r1319695377
X-GitHub-Login: bjornfor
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

> I think it's too much work to bolt this on to the fragile and slow CLI, and this way it is at least flexible.

Ok. But why is fully declarative that much harder? List all users in database, remove the ones not listed in the config?

>While I personally would like a fully declarative style here, I'm not sure that it will work properly for everyone in practice.

We could have an option like `mutableUsers`? Fully declarative by default, opt-out to Ansible style declarativeness if desired, or no provisioning at all (upstream preferred way)?

Btw, I realize that https://github.com/glauth/glauth might be more aligned with "fully declarative" configuration. But kanidm seems so nice :-)
