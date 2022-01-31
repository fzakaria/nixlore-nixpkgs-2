From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/{jitsi-meet,prosody}: Support JWT authentication in Jitsi
Date: Mon, 31 Jan 2022 18:05:42 +0000
Message-ID: <152890.rc795932839@nixpkgs.nixlore.dev>
In-Reply-To: <152890.patch.4d9d2024ef8a@nixpkgs.nixlore.dev>
References: <152890@nixpkgs.nixlore.dev> <152890.patch.4d9d2024ef8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152890#discussion_r795932839
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
> @@ -1,12 +1,13 @@
> [...]
>  , withLibevent ? true
>  , withDBI ? true
>  # use withExtraLibs to add additional dependencies of community modules
>  , withExtraLibs ? [ ]
>  , withOnlyInstalledCommunityModules ? [ ]
> -, withCommunityModules ? [ ] }:
> +, withCommunityModules ? (lib.optionals withJitsiModules ["auth_token"])
> +, withJitsiModules ? true }:

```suggestion
, withJitsiModules ? false }:
```
