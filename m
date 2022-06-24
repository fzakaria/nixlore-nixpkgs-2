From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polaris: init at 0.13.5
Date: Fri, 24 Jun 2022 04:09:52 +0000
Message-ID: <178052.rc905700303@nixpkgs.nixlore.dev>
In-Reply-To: <178052.patch.cfd3b6255e28@nixpkgs.nixlore.dev>
References: <178052@nixpkgs.nixlore.dev> <178052.patch.cfd3b6255e28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178052#discussion_r905700303
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/polaris.nix b/nixos/modules/services/misc/polaris.nix
> @@ -0,0 +1,135 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = rec {
> +        User = cfg.user;
> +        Group = cfg.group;
> +        StateDirectory = "polaris";
> +        CacheDirectory = "polaris";
> +        ExecStart = builtins.concatStringsSep " " [

I'd avoid using builtins directly like this and instead use the lib function (which falls back to the old implementation if the builtin doesn't exist) but I don't think we have an actual policy on this
