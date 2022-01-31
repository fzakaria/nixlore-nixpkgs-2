From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/{jitsi-meet,prosody}: Support JWT authentication in Jitsi
Date: Mon, 31 Jan 2022 18:11:41 +0000
Message-ID: <152890.rc795937656@nixpkgs.nixlore.dev>
In-Reply-To: <152890.patch.4d9d2024ef8a@nixpkgs.nixlore.dev>
References: <152890@nixpkgs.nixlore.dev> <152890.patch.4d9d2024ef8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152890#discussion_r795937656
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
> @@ -68,6 +81,7 @@ stdenv.mkDerivation rec {
>        ${concatMapStringsSep "\n" (module: ''
>          cp -r $communityModules/mod_${module} $out/lib/prosody/modules/
>        '') (lib.lists.unique(nixosModuleDeps ++ withCommunityModules ++ withOnlyInstalledCommunityModules))}
> +      ${lib.optionalString withJitsiModules "cp -R $jitsiMeet/resources/prosody-plugins/* $out/lib/prosody/modules/"}

```suggestion
      ${lib.optionalString withJitsiModules "cp -R ${jitsi-meet}/resources/prosody-plugins/* $out/lib/prosody/modules/"}
```
