From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] systemd: 253.5 -> 254.3
Date: Mon, 02 Oct 2023 12:43:00 +0000
Message-ID: <243242.rc1342637895@nixpkgs.nixlore.dev>
In-Reply-To: <243242.patch.c56ec54ba53a@nixpkgs.nixlore.dev>
References: <243242@nixpkgs.nixlore.dev> <243242.patch.c56ec54ba53a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243242#discussion_r1342637895
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -146,17 +149,21 @@ assert withCoredump -> withCompression;
>  assert withHomed -> withCryptsetup;
>  assert withHomed -> withPam;
>  assert withUkify -> withEfi;
> +assert withRepart -> withCryptsetup;
> +assert withBootloader -> withEfi;

This breaks cross compilation for powerpc:

```
> nix-build --arg crossSystem '{ config = "powerpc64le-unknown-linux-gnu"; }' -A systemd
error:
       … while evaluating a branch condition

         at /home/sascha/git/nixpkgs/lib/customisation.nix:86:7:

           85|     in
           86|       if builtins.isAttrs result then
             |       ^
           87|         result // {

       … while calling the 'isAttrs' builtin

         at /home/sascha/git/nixpkgs/lib/customisation.nix:86:10:

           85|     in
           86|       if builtins.isAttrs result then
             |          ^
           87|         result // {

       error: assertion '(withBootloader -> withEfi)' failed

       at /home/sascha/git/nixpkgs/pkgs/os-specific/linux/systemd/default.nix:153:1:

          152| assert withRepart -> withCryptsetup;
          153| assert withBootloader -> withEfi;
             | ^
          154| # passwdqc is not packaged in nixpkgs yet, if you want to fix this, please submit a PR.
```
