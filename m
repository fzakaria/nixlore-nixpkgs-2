From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jitsi-meet and prosody Added ownerallowkick patch and all_owners module
Date: Wed, 20 Apr 2022 09:39:07 +0000
Message-ID: <155755.rc853936310@nixpkgs.nixlore.dev>
In-Reply-To: <155755@nixpkgs.nixlore.dev>
References: <155755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155755#discussion_r853936310
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
> @@ -1,12 +1,14 @@
> [...]
>  , nixosTests
>  , withLibevent ? true
>  , withDBI ? true
>  # use withExtraLibs to add additional dependencies of community modules
>  , withExtraLibs ? [ ]
>  , withExtraLuaPackages ? _: [ ]
>  , withOnlyInstalledCommunityModules ? [ ]
> +, withOwnerAllowKickPatch ? false

Not sure if I like this approach. I think I would prefer something like `extraPatches ? []` and them we could pass `${jitsi-meet-prosody}/share/prosody-plugins/muc_owner_allow_kick.patch` as parameter when we want to apply the patch?

Not sure if it will work though, since you seem to be patching a specific file.
