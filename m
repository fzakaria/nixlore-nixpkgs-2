From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trickster: 0.1.10 -> 1.1.5
Date: Thu, 09 Jun 2022 19:49:40 +0000
Message-ID: <177081.rc893897644@nixpkgs.nixlore.dev>
In-Reply-To: <177081.patch.82497b0e9f6b@nixpkgs.nixlore.dev>
References: <177081@nixpkgs.nixlore.dev> <177081.patch.82497b0e9f6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177081#discussion_r893897644
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/trickster/trickster.nix b/pkgs/servers/trickster/trickster.nix
> @@ -1,26 +1,50 @@
> [...]
> +  preBuild =
> +    let
> +      ldflags = with lib;
> +        concatStringsSep " " (
> +          [ "-extldflags '-static'" "-s" "-w" ] ++
> +          (mapAttrsToList (k: v: "-X main.application${k}=${v}") {
> +            BuildTime = "1970-01-01T00:00:00+0000";
> +            GitCommitID = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";

Should I add a real commit hash here?
