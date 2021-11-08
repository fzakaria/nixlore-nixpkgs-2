From: "pmeiyu" <pmeiyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add webdav package and webdav service
Date: Mon, 08 Nov 2021 14:33:17 +0000
Message-ID: <145035.rc744780904@nixpkgs.nixlore.dev>
In-Reply-To: <145035.rc744721610@nixpkgs.nixlore.dev>
References: <145035@nixpkgs.nixlore.dev> <145035.rc744721610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145035#discussion_r744780904
X-GitHub-Login: pmeiyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/webdav.nix b/nixos/modules/services/network-filesystems/webdav.nix
> @@ -0,0 +1,91 @@
> [...]
> +      group = mkOption {
> +        type = types.str;
> +        default = "webdav";
> +        description = "Group under which WebDAV runs.";
> +      };
> +
> +      settings = mkOption {
> +        type = types.anything;

I prefer to use a nix attribute set for config and convert the result to a json file. This project has a [weird bug](https://github.com/hacdias/webdav/issues/73) for JSON config file, so the result config file has to be YAML.  Do you think we should change this type to YAML too?
