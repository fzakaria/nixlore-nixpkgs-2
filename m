From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 7.5.1 -> 7.5.2
Date: Thu, 29 Dec 2022 03:17:17 +0000
Message-ID: <208185.rc1058706991@nixpkgs.nixlore.dev>
In-Reply-To: <208185.patch.27e22f63403d@nixpkgs.nixlore.dev>
References: <208185@nixpkgs.nixlore.dev> <208185.patch.27e22f63403d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208185#discussion_r1058706991
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mattermost/default.nix b/pkgs/servers/mattermost/default.nix
> @@ -29,6 +30,11 @@ buildGoModule rec {
>      "-s"
>      "-w"
>      "-X github.com/mattermost/mattermost-server/v6/model.Version=${version}"
> +    "-X github.com/mattermost/mattermost-server/v6/model.BuildNumber=${version}-nixpkgs"
> +    "-X github.com/mattermost/mattermost-server/v6/model.BuildDate=1970-01-01"
> +    "-X github.com/mattermost/mattermost-server/v6/model.BuildHash=${gitRev}"
> +    "-X github.com/mattermost/mattermost-server/v6/model.BuildHashEnterprise=${gitRev}"
> +    "-X github.com/mattermost/mattermost-server/v6/model.BuildEnterpriseReady=false"

All the build info is empty in NixOS 22.11, this fixes it:

```
$ ./result/bin/mattermost version
Version: 7.5.2
Build Number: 7.5.2-nixpkgs
Build Date: 1970-01-01
Build Hash: v7.5.2
Build Enterprise Ready: false
```
