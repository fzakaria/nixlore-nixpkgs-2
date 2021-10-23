From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Sat, 23 Oct 2021 07:51:40 +0000
Message-ID: <119110.rc734939280@nixpkgs.nixlore.dev>
In-Reply-To: <119110.rc734921455@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev> <119110.rc734921455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r734939280
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -0,0 +1,444 @@
> [...]
> +
> +      environment = env;
> +
> +      path = with pkgs; [ bashInteractive ffmpeg nodejs-16_x openssl yarn youtube-dl ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStartPre = let preStartScript = pkgs.writeScript "peertube-pre-start.sh" ''

The service is still not using `LoadCredentials`. I am happy to merge though as I realise that this PR has been going on for too long now. In the future if you are interested, we can discuss this more.
