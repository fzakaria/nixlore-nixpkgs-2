From: "CameronNemo" <CameronNemo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/envoy: init
Date: Mon, 04 Apr 2022 17:21:37 +0000
Message-ID: <166894.rc841975193@nixpkgs.nixlore.dev>
In-Reply-To: <166894.rc841126283@nixpkgs.nixlore.dev>
References: <166894@nixpkgs.nixlore.dev> <166894.rc841126283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166894#discussion_r841975193
X-GitHub-Login: CameronNemo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/envoy.nix b/nixos/modules/services/networking/envoy.nix
> @@ -0,0 +1,76 @@
> [...]
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ pkgs.envoy ];
> +    users.groups._envoy = { };
> +    users.users._envoy = {
> +      description = "Envoy service user";
> +      group = "_envoy";
> +      isSystemUser = true;
> +    };

with my current configuration, yes. But I am not sure how it would be handled if a user wanted to maintain access/error logs in files (rather than being sent to stdout/err as in my current config). I was concerned that might lead to issues with dynamic user/group. Also can the cache be reused across reboots with a dynamic user/group?
