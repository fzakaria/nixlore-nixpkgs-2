From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/users-group: Add 'homeMode' option.
Date: Mon, 16 May 2022 17:30:24 +0000
Message-ID: <168168.rc873986175@nixpkgs.nixlore.dev>
In-Reply-To: <168168.rc871040556@nixpkgs.nixlore.dev>
References: <168168@nixpkgs.nixlore.dev> <168168.rc871040556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168168#discussion_r873986175
X-GitHub-Login: fedeinthemix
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

I agree that `homeMode = "7"` is uncommon, but it's exactly the same behavior as the unix `chmod` command and what most would expect. The current `[0-7]{1,5}` allows for arbitrary settings with expected results. I don't like having hardcoded settings if avoiding it is simple and gives the expected result in conformance with the standard tool for the job.

If you really don't want to allow a single digit, then I would rather propose `[0-7]{3,5}`. This way one is forced to set the basic permissions and can still use the special ones if needed. 

My preference is still for the initial proposal for the given reasons.
