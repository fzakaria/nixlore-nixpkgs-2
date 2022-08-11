From: "Informatic" <Informatic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plymouth: fix theme dependency resolution in systemd stage 1
Date: Thu, 11 Aug 2022 06:02:34 +0000
Message-ID: <179619.c1211581755@nixpkgs.nixlore.dev>
In-Reply-To: <179619@nixpkgs.nixlore.dev>
References: <179619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179619#issuecomment-1211581755
X-GitHub-Login: Informatic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My motivation behind just showing a warning and not crashing outright is
that, in general, the whole "theme dependency" is not really a standardized
thing. I can see how this could match eg. some path in a comment and error
out.

If someone tests out all default/nixpkgs packaged Plymouth themes and
checks if they work properly, we can probably switch it to exiting out on
missing dependencies.

Otherwise, to prevent any unexpected breakage, I would leave it as is, and
will just assume people will notice the warning if something goes wrong
(when trying out new themes).

On Thu, 11 Aug 2022, 04:32 Majiir Paktu, ***@***.***> wrote:

> ***@***.**** commented on this pull request.
>
> Tested this on nixos-22.05. It fixes an issue (#26722
> <https://github.com/NixOS/nixpkgs/issues/26722>) where the graphical
> password prompt is not shown for the default bgrt theme.
> ------------------------------
>
> In nixos/modules/system/boot/plymouth.nix
> <https://github.com/NixOS/nixpkgs/pull/179619#discussion_r943052965>:
>
> > @@ -184,9 +184,14 @@ in
>
>            mkdir $out
>
>            cp -r ${themesEnv}/share/plymouth/themes/${cfg.theme} $out
>
>            # Copy more themes if the theme depends on others
>
> -          for theme in $(grep -hRo '/etc/plymouth/themes/.*$' ${themesEnv} | xargs -n1 basename); do
>
> -              if [[ -d "${themesEnv}/theme" ]]; then
>
> -                  cp -r "${themesEnv}/theme" $out
>
> +          for theme in $(grep -hRo '/etc/plymouth/themes/.*$' $out | xargs -n1 basename); do
>
> +              if [[ -d "${themesEnv}/share/plymouth/themes/$theme" ]]; then
>
> +                  if [[ ! -d "$out/$theme" ]]; then
>
> +                    echo "Adding dependent theme: $theme"
>
> +                    cp -r "${themesEnv}/share/plymouth/themes/$theme" $out
>
> +                  fi
>
> +              else
>
> +                echo "Missing theme dependency: $theme"
>
>
> Should we fail the build when there is a theme dependency missing?
> ⬇️ Suggested change
>
> -                echo "Missing theme dependency: $theme"
>
> +                echo "Missing theme dependency: $theme"
>
> +                exit 1
>
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/179619#pullrequestreview-1069120256>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAIUEXRRJD7SETSRBUTB223VYRQ5DANCNFSM52HCRWUQ>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
