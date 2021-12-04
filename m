From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network: add gre virtual interfaces
Date: Sat, 04 Dec 2021 21:50:42 +0000
Message-ID: <148637.rc762470094@nixpkgs.nixlore.dev>
In-Reply-To: <148637.patch.5ce70619451a@nixpkgs.nixlore.dev>
References: <148637@nixpkgs.nixlore.dev> <148637.patch.5ce70619451a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148637#discussion_r762470094
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -1215,6 +1230,12 @@ in
>          message = ''
>            Setting a MAC Address for tun device ${i.name} isn't supported.
>          '';
> +      })) ++ (forEach interfaces (i: {
> +        assertion = (i.virtual && (i.virtualType == "gretun" ||
> +                                   i.virtualType == "gretap")) -> i.gre.remote != null;

this check cannot fail currently since `gre.remote` is of type `str`, which forbids `null` values. values that are not set in the config are not set to `null` automatically, they are set to an error value. `gre.remote` should probably also be a `nullOr`.
