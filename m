From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Thu, 15 Dec 2022 11:31:17 +0000
Message-ID: <192285.rc1049529071@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc1049100387@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc1049100387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1049529071
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
> @@ -0,0 +1,1029 @@
> [...]
> +        type = types.nonEmptyStr;
> +        default = "akkoma";
> +        description = mdDoc "Group account under which Akkoma runs.";
> +      };
> +
> +      stateDir = mkOption {
> +        type = absolutePath;
> +        default = "/var/lib/akkoma";

I can’t think of many reasons to not use the default state directory location – it might useful for people migrating from Pleroma. But relying `tmpfiles` feels like an elegant solution that introduces very little extra complexity.

I think I’ll go for option 2.
