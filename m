From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1-systemd: Add keymap support
Date: Thu, 23 Jun 2022 07:26:20 +0000
Message-ID: <168600.c1164050820@nixpkgs.nixlore.dev>
In-Reply-To: <168600@nixpkgs.nixlore.dev>
References: <168600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168600#issuecomment-1164050820
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


*From: *Michele Guerini Rocco ***@***.***>
*To: *NixOS/nixpkgs ***@***.***>
*CC: *Janne Heß ***@***.***>; Mention ***@***.***>
*Date: *23 Jun 2022 08:08:37
*Subject: *Re: [NixOS/nixpkgs] nixos/stage-1-systemd: Add keymap support
(PR #168600)

> ***@***.**** commented on this pull request.
>
> ----------------------------------------
>
> In
> nixos/modules/config/console.nix[https://github.com/NixOS/nixpkgs/pull/168600#discussion_r904614444]:
>
>>            kbd_mode ${if isUnicode then "-u" else "-a"} -C
>> /dev/console
>            printf "\033%%${if isUnicode then "G" else "@"}" >>
> /dev/console
>            loadkmap < ${optimizedKeymap}
> 
>            ${optionalString cfg.earlySetup ''
>              setfont -C /dev/console
> $extraUtils/share/consolefonts/font.psf
>            ''}
> -        '';
> +        '');
> +
> +        boot.initrd.systemd.contents = {
> +          "/etc/kbd".source = "${consoleEnv
> config.boot.initrd.systemd.package.kbd}/share";
>
> Do you mind explaining me what exactly are you doing here?
> What is *config.boot.initrd.systemd.package.kbd* and how is it
> different from pkgs.kbd?

systemd hardcodes the path to the kbd binary during build. When testing,
I, was temporarily using systemd from unstable, meaning that the two kbd
packages were different which broke vconsole setup.

>
> Also, below, couldn't you just add *consoleEnv* to the storePaths?

No, the search path is in /etc

>
> —
> Reply to this email directly, view it on
> GitHub[https://github.com/NixOS/nixpkgs/pull/168600#pullrequestreview-1016433669],
> or
> unsubscribe[https://github.com/notifications/unsubscribe-auth/ABF53R4VMAH5VVSJ2KFJF2DVQP5NPANCNFSM5TNCBSJA].
> You are receiving this because you were mentioned.[Tracking
> image][https://github.com/notifications/beacon/ABF53R25RA7QR5VPEDA7XPTVQP5NPA5CNFSM5TNCBSJKYY3PNVWWK3TUL52HS4DFWFIHK3DMKJSXC5LFON2FEZLWNFSXPKTDN5WW2ZLOORPWSZGOHSKYYBI.gif]
>
