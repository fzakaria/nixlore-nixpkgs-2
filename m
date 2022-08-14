From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: selector 'glibc-locales' matches no derivations
Date: Sun, 14 Aug 2022 08:59:32 +0000
Message-ID: <183960.c1214315148@nixpkgs.nixlore.dev>
In-Reply-To: <183960@nixpkgs.nixlore.dev>
References: <183960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183960#issuecomment-1214315148
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(click to open some confused analysis)
Could the errors be related to:
* #38991

I have two machines with near identical configuration (and no intentional changes in locale config AFAICT).
The one that has no warnings/errors looks like this:
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.11 (Raccoon), 22.11pre398503.4bdf4169ad2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - channels(eddy): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

$ env | grep -i locale
LOCALE_ARCHIVE_2_27=/nix/store/s3bf05my50y37v88mm6krs1x4s7399rn-glibc-locales-2.35-163/lib/locale/locale-archive
LOCALE_ARCHIVE=/run/current-system/sw/lib/locale/locale-archive
```
Note the `LOCALE_ARCHIVE_2_27` env var - I don't have that on the machine that's complaining!

The path does seem to be present on both machines, and if I set it the right value, `locale` starts working.

I have no idea what sets that env var, if I'm going to lose it next time I upgrade, etc.

<hr/>

Nevermind, did more testing, I'm pretty sure I was only affected by this:
* #177318

It only *just so happens* that I only have `home-manager` set up on one of those machines, [and that seems to have logic to set `LOCALE_ARCHIVE_2_27` to the full locale archive all on its own](https://github.com/nix-community/home-manager/blob/781d25b315def05cd7ede3765226c54216f0b1fe/modules/config/i18n.nix#L26-L34).
