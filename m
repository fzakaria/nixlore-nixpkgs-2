From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Sat, 09 Dec 2023 10:21:30 +0000
Message-ID: <105910.rc1421393014@nixpkgs.nixlore.dev>
In-Reply-To: <105910.rc1414586478@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev> <105910.rc1414586478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r1421393014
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

> > If we just wanted to activate the generation and don't care about the action I guess we could also just run `/nix/var/nix/profiles/system-$generation-link/activate`...
> 
> Yes, this is basically what I wanted to do.

I just implemented it with "feature parity" to the `--rollback`. I personally mostly use `switch` as an action, but maybe e.g. someone could want to set a "known good generation" as a default after a reboot when testing a server update and on error they can just do a reboot and everything should be back to normal. Could something like this be a use case (and if not, just out of curiosity: why would it be one for rollback)?

> > Did I misunderstand you or do you have a reproduction by any chance?
> 
> I think this is what I did, yes.

Very interesting... This should not happen (https://github.com/NixOS/nixpkgs/pull/105910/files#diff-fc23c722779993fcffc932965cd143b265aa196d577ca10173b63e5bdcbc0001R608-R609) and also the test that I wrote above passes... 🤔 I really don't have a clue how this could have happened... Anyone has any idea (or even better can add a failing test case)?
