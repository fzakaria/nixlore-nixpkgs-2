From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 7.5.1 -> 7.5.2
Date: Fri, 30 Dec 2022 13:34:06 +0000
Message-ID: <208185.rc1059393426@nixpkgs.nixlore.dev>
In-Reply-To: <208185.patch.27e22f63403d@nixpkgs.nixlore.dev>
References: <208185@nixpkgs.nixlore.dev> <208185.patch.27e22f63403d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208185#discussion_r1059393426
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mattermost/default.nix b/pkgs/servers/mattermost/default.nix
> @@ -29,6 +29,11 @@ buildGoModule rec {
>      "-s"
>      "-w"
>      "-X github.com/mattermost/mattermost-server/v6/model.Version=${version}"
> +    "-X github.com/mattermost/mattermost-server/v6/model.BuildNumber=${version}-nixpkgs"
> +    "-X github.com/mattermost/mattermost-server/v6/model.BuildDate=1970-01-01"
> +    "-X github.com/mattermost/mattermost-server/v6/model.BuildHash=v${gitRev}"
> +    "-X github.com/mattermost/mattermost-server/v6/model.BuildHashEnterprise=v${gitRev}"

eval fails because gitRev isn't set
