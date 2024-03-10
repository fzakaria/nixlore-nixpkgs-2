From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: add basic provisioning
Date: Sun, 10 Mar 2024 20:40:30 +0000
Message-ID: <251598.rc1518977452@nixpkgs.nixlore.dev>
In-Reply-To: <251598.rc1319562943@nixpkgs.nixlore.dev>
References: <251598@nixpkgs.nixlore.dev> <251598.rc1319562943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251598#discussion_r1518977452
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

Pushed an update right now, the new utility can track entities and thus `present = false;` is no longer required. Both explicit and implicit mode are supported and can be selected by specifying `autoRemove = true/false`.
