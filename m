From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: add basic provisioning
Date: Fri, 08 Sep 2023 09:47:01 +0000
Message-ID: <251598.rc1319636467@nixpkgs.nixlore.dev>
In-Reply-To: <251598.rc1319562943@nixpkgs.nixlore.dev>
References: <251598@nixpkgs.nixlore.dev> <251598.rc1319562943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251598#discussion_r1319636467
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

You are right you will need to specify `present = false` right now. In theory I could make it fully declarative but in practice this isn't feasible right now without writing an external tool that directly interacts with the kanidm API (which I might consider doing once the API is stable). I think it's too much work to bolt this on to the fragile and slow CLI, and this way it is at least flexible.

While I personally would like a fully declarative style here, I'm not sure that it will work properly for everyone in practice. As with all database systems you usually want to retain some kind of state and mutability at runtime. I don't know where this boundary will be and I don't know enough use cases to gauge this myself. It's hard to tell whether this would have a negative impact in some cases that I'm not aware of, especially since provisioning for other databases in nixpkgs works similarly.
