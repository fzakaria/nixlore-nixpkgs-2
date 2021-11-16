From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: split into mattermost-server and mattermost-webapp
Date: Tue, 16 Nov 2021 12:25:16 +0000
Message-ID: <142140.rc750218642@nixpkgs.nixlore.dev>
In-Reply-To: <142140.patch.4ecb5f08baae@nixpkgs.nixlore.dev>
References: <142140@nixpkgs.nixlore.dev> <142140.patch.4ecb5f08baae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142140#discussion_r750218642
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mattermost/default.nix b/pkgs/servers/mattermost/default.nix
> @@ -1,58 +1,14 @@
> [...]
> -    ldflags = [
> -      "-s" "-w" "-X github.com/mattermost/mattermost-server/v${lib.versions.major version}/model.BuildNumber=${version}"
> -    ];
> -
> +{ lib, mattermost-server, mattermost-webapp, buildEnv }:
> +
> +buildEnv {
> +  name = "mattermost-${mattermost-server.version}";

Does buildEnv not take pname+version?
