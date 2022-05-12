From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/users-group: Add 'homeMode' option.
Date: Thu, 12 May 2022 07:30:52 +0000
Message-ID: <168168.rc871040556@nixpkgs.nixlore.dev>
In-Reply-To: <168168.patch.311aa6d05d57@nixpkgs.nixlore.dev>
References: <168168@nixpkgs.nixlore.dev> <168168.patch.311aa6d05d57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168168#discussion_r871040556
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -139,6 +139,12 @@ let
>          description = "The user's home directory.";
>        };
>  
> +      homeMode = mkOption {
> +        type = types.strMatching "[0-7]{1,5}";

i think chmod only takes four digits

```suggestion
        type = types.strMatching "[0-7]{1,4}";
```
