From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pulseaudioFull: fix wrapGApp wrapping, fix vm tests
Date: Fri, 19 Aug 2022 12:41:19 +0000
Message-ID: <180976.rc950148479@nixpkgs.nixlore.dev>
In-Reply-To: <180976.patch.64d256ab1539@nixpkgs.nixlore.dev>
References: <180976@nixpkgs.nixlore.dev> <180976.patch.64d256ab1539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180976#discussion_r950148479
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pulseaudio.nix b/nixos/tests/pulseaudio.nix
> @@ -35,12 +35,14 @@ let
> [...]
> +              package = pkgs.pulseaudioFull;
>              };
>  
>              environment.systemPackages = [ testers.testPlay pkgs.pavucontrol ]
>                ++ lib.optional pkgs.stdenv.isx86_64 testers.testPlay32;
>            } // lib.optionalAttrs systemWide {
> -            users.users.alice.extraGroups = [ "audio" ];
> +            users.users.alice.extraGroups = [ "pulse-access" ];

@astro this is the exact problem we had on pulsebert
