From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plausible: add invite only registrations
Date: Fri, 13 Oct 2023 14:24:57 +0000
Message-ID: <260877.rc1358339733@nixpkgs.nixlore.dev>
In-Reply-To: <260877.patch.09794b1ee4fc@nixpkgs.nixlore.dev>
References: <260877@nixpkgs.nixlore.dev> <260877.patch.09794b1ee4fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260877#discussion_r1358339733
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -78,9 +78,9 @@ in {
>      server = {
>        disableRegistration = mkOption {
>          default = true;
> -        type = types.bool;
> +        type = with types; either bool string;

You can avoid having to add an explicit assertion below by using an enum here.

```suggestion
        type = types.enum [true false "invite_only"];
```
