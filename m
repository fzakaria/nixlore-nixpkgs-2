From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/luksroot: add renewKey option
Date: Tue, 12 Jan 2021 08:20:59 +0000
Message-ID: <107038.rc555585883@nixpkgs.nixlore.dev>
In-Reply-To: <107038.patch.01beccd54d0e@nixpkgs.nixlore.dev>
References: <107038@nixpkgs.nixlore.dev> <107038.patch.01beccd54d0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107038#discussion_r555585883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -277,38 +277,40 @@ let
> [...]
> -        done;
> -        echo "ok"
> -
> -        new_iterations="$iterations"
> -        ${optionalString (yubikey.iterationStep > 0) ''
> -        new_iterations="$(($new_iterations + ${toString yubikey.iterationStep}))"
> +        ${optionalString yubikey.renewKey ''
> +          echo -n "Gathering entropy for new salt (please enter random keys to generate entropy if this blocks for long)..."

```suggestion
          echo -n "Gathering entropy for new salt (please press some random keys to generate entropy if this blocks for long)..."
```
