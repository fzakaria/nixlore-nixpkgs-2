From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Tue, 05 Dec 2023 21:50:02 +0000
Message-ID: <105910.rc1416317909@nixpkgs.nixlore.dev>
In-Reply-To: <105910.rc1414586478@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev> <105910.rc1414586478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r1416317909
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -68,6 +69,14 @@ while [ "$#" -gt 0 ]; do
>        --rollback)
>          rollback=1
>          ;;
> +      --generation)
> +        if [ $# -eq 0 ]; then
> +            log "Must provide a generation number"
> +            log "Usage: \`$(basename "$0") ${action:-switch} --generation <NUMBER>'"

That is interesting - I don't think this happened to me before :thinking: Where did you see this behavior? If it is in the tests: the first three tests don't actually do the `--generation`, but they create the generations, so there it is expected that they build the config files...

I know it isn't a good answer, but: I don't really know what I am doing (at least not 3 years after I first wrote this patch). I just adapted the code for the `--rollback` since I thought they would be more or less identical... I have forgotten the few things I knew about the nix-env stuff and the rest on how this is activated :see_no_evil: If we just wanted to activate the generation and don't care about the action I guess we could also just run `/nix/var/nix/profiles/system-$generation-link/activate`...

I tried to add a test for the `boot --generation`, but something is strange (maybe the QEMU runs some kind of tempfs - at least after the `machine.reboot()` and it doesn't have nix-channels or actually the old generations any more on the disk) and so I could only check that the current generation was still active...
