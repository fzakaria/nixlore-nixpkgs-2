From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: execute a single lego command
Date: Thu, 18 Jun 2020 14:53:50 +0000
Message-ID: <91042.rc442289268@nixpkgs.nixlore.dev>
In-Reply-To: <91042.patch.cc37d7edd785@nixpkgs.nixlore.dev>
References: <91042@nixpkgs.nixlore.dev> <91042.patch.cc37d7edd785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91042#discussion_r442289268
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -363,6 +376,7 @@ in
>                          '';
>                        in
>                          "+${script}";
> +                    Restart = "on-failure";

I don‘t have a source right now. But I think I remember that restart on failure is considered evil by lets encrypt. So enabling this on default in nixos might actually be a ddos.
But I might be wrong on this …
