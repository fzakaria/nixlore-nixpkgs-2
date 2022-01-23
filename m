From: "novmar" <novmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jitsi-meet and prosody Added ownerallowkick patch and all_owners module
Date: Sun, 23 Jan 2022 18:35:18 +0000
Message-ID: <155755.rc790314144@nixpkgs.nixlore.dev>
In-Reply-To: <155755.rc789283553@nixpkgs.nixlore.dev>
References: <155755@nixpkgs.nixlore.dev> <155755.rc789283553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155755#discussion_r790314144
X-GitHub-Login: novmar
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

now it is removed at all. it was just test, when i was learning how it works :-)
