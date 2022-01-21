From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jitsi-meet and prosody Added ownerallowkick patch and all_owners module
Date: Fri, 21 Jan 2022 01:57:30 +0000
Message-ID: <155755.rc789283553@nixpkgs.nixlore.dev>
In-Reply-To: <155755@nixpkgs.nixlore.dev>
References: <155755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155755#discussion_r789283553
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
> @@ -80,6 +82,10 @@ stdenv.mkDerivation rec {
>        wrapProgram $out/bin/prosody-migrator \
>          --prefix LUA_PATH ';' "$LUA_PATH" \
>          --prefix LUA_CPATH ';' "$LUA_CPATH"
> +      ${lib.optionalString withOwnerAllowKickPatch ''
> +        cat ${pkgs.jitsi-meet-prosody}/share/prosody-plugins/muc_owner_allow_kick.patch > $out/lib/prosody/modules/test

what does this do? can't this `cat` just be omitted?
