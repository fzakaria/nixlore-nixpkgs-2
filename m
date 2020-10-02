From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xonotic: init
Date: Fri, 02 Oct 2020 18:23:45 +0000
Message-ID: <98739.rc498981953@nixpkgs.nixlore.dev>
In-Reply-To: <98739.rc495451411@nixpkgs.nixlore.dev>
References: <98739@nixpkgs.nixlore.dev> <98739.rc495451411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98739#discussion_r498981953
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/xonotic.nix b/nixos/modules/services/games/xonotic.nix
> @@ -0,0 +1,130 @@
> [...]
> +          duel
> +        '';
> +        default = "";
> +      };
> +
> +      preStart = mkOption {
> +        type = types.lines;
> +        description = "command to execute before starting xonotic";

thanks for recognizing that. i think UX is the most important thing for the success of a project, but i'm not a professional in that area :D

"preStart" and the description seems descriptive. mentioning that it is a shell command would also help.

i would question why it's needed at all. for installing additional maps, packaging them and adding to some list would be more reproducible and intuitive. but when the user wants to add more content, a `dataDir` option would be better
