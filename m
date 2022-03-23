From: "rbreslow" <rbreslow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flywheel-cli: init at 16.2.0
Date: Wed, 23 Mar 2022 15:44:42 +0000
Message-ID: <165458.rc833425579@nixpkgs.nixlore.dev>
In-Reply-To: <165458.patch.603e9d7b6483@nixpkgs.nixlore.dev>
References: <165458@nixpkgs.nixlore.dev> <165458.patch.603e9d7b6483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165458#discussion_r833425579
X-GitHub-Login: rbreslow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/flywheel-cli/default.nix b/pkgs/applications/science/biology/flywheel-cli/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, stdenv
> +, fetchurl
> +, unzip
> +}:
> +
> +let
> +  inherit (stdenv.targetPlatform) system;
> +  throwSystem = throw "Unsupported system: ${system}";

I saw a few packages using this pattern, like [Slack](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/instant-messengers/slack/default.nix).
