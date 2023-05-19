From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-repart: enable creating root partition
Date: Fri, 19 May 2023 13:30:43 +0000
Message-ID: <232533.rc1198961895@nixpkgs.nixlore.dev>
In-Reply-To: <232533.patch.ef80e11032c6@nixpkgs.nixlore.dev>
References: <232533@nixpkgs.nixlore.dev> <232533.patch.ef80e11032c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232533#discussion_r1198961895
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/repart.nix b/nixos/modules/system/boot/systemd/repart.nix
> @@ -119,6 +145,11 @@ in
>        additionalUpstreamSystemUnits = [
>          "systemd-repart.service"
>        ];
> +
> +      services.systemd-repart = {
> +        requires = [ "nixos-activation.service" ];
> +        after = [ "nixos-activation.service" ];
> +      };

I didn't mean you should add this to the stage 2 unit. `nixos-activation.service` is the unit in stage 1 that runs NixOS activation so that the OS is setup up for transition into stage 2. I meant that we would need these orderings in stage 1, however I'm realizing now that I was wrong about that. Given that we're including the partition definitions in stage 1 now, literally all we need is `sysroot.mount`. So it's fine without anything to do with `nixos-activation.service` at all. My bad.
