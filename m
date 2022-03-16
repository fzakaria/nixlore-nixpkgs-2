From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: systemd: split off helper functions into systemd-lib
Date: Wed, 16 Mar 2022 19:04:25 +0000
Message-ID: <164317.rc828353780@nixpkgs.nixlore.dev>
In-Reply-To: <164317.rc828281196@nixpkgs.nixlore.dev>
References: <164317@nixpkgs.nixlore.dev> <164317.rc828281196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164317#discussion_r828353780
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -235,4 +236,205 @@ in rec {
> [...]
> +      '').overrideAttrs (_: {
> +        # The derivation name is different from the script file name
> +        # to keep the script file name short to avoid cluttering logs.
> +        name = "unit-script-${scriptName}";
> +      });
> +    in "${out}/bin/${scriptName}";
> +
> +  unitConfig = { config, options, ... }: {

I fully agree with your comments. However, this PR was made to have make it easier to merge. It is the minimal amount of changes that I need to reuse systemd options for systemd in initramfs.

This PR was split off from https://github.com/NixOS/nixpkgs/pull/164016. It was suggested to me to keep the PRs as small as possible to avoid long review a long review process and avoid it going out-of-date quickly. I think that is indeed the right way to go, so I'm going to keep creating smallish PRs to move towards the goal of having a cleaner systemd module as well as reusing parts in systemd.user and initramfs.

For your interest, I have also tried to create individual 'submodules' for each part of the common systemd options. `units`, `services`, `paths`, `mounts`, etc. That work is already done, but I'm going to wait to create a PR for that because I need as least the changes in this PR to accomplish it.

See https://github.com/bobvanderlinden/nixpkgs/commit/e5ad5b33604e9cb7bf2c37df179518140db7e430. I'm also very interested in feedback on this one... though I do know it will be a long while before that can even be considered for reviewing.
