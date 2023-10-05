From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sway: add enableRealtime option
Date: Thu, 05 Oct 2023 09:52:03 +0000
Message-ID: <259066.rc1347137418@nixpkgs.nixlore.dev>
In-Reply-To: <259066.rc1346669756@nixpkgs.nixlore.dev>
References: <259066@nixpkgs.nixlore.dev> <259066.rc1346669756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259066#discussion_r1347137418
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/sway.nix b/nixos/modules/programs/wayland/sway.nix
> @@ -42,6 +42,11 @@ in {
>        <https://github.com/swaywm/sway/wiki> and
>        "man 5 sway" for more information'');
> 
> +    enableRealtime = mkEnableOption (lib.mdDoc ''
> +      add CAP_SYS_NICE capability on `sway` binary for realtime scheduling
> +      privileges. This may improve latency and reduce stuttering, specially in
> +      high load scenarios'');

IMO the way better solution for this to work is to raise `rtprio` to one for every user. This way we don't need to mess with the capability handling.

Edit: I guess the capabilities no longer break steam since c945723356c17f0570217dedefac645721d6fb70 disabled the bubblewrap security features. I think it's still not a good idea to give `SYS_CAP_NICE` to every process spawned by sway, so IMO, at least a small sway patch is required.
