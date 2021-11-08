From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add webdav package and webdav service
Date: Mon, 08 Nov 2021 13:30:15 +0000
Message-ID: <145035.rc744724521@nixpkgs.nixlore.dev>
In-Reply-To: <145035.patch.5609f84d1b77@nixpkgs.nixlore.dev>
References: <145035@nixpkgs.nixlore.dev> <145035.patch.5609f84d1b77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145035#discussion_r744724521
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/webdav.nix b/nixos/modules/services/network-filesystems/webdav.nix
> @@ -0,0 +1,91 @@
> [...]
> +        default = "webdav";
> +        description = "Group under which WebDAV runs.";
> +      };
> +
> +      settings = mkOption {
> +        type = types.anything;
> +        default = { };
> +        description = "Attrset that is converted and passed as config file.";

Please link to upstream documentation. Additionally, please make special note that the configuration file supports storing credentials in an external file, which can be provided by [EnvironmentFile](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#EnvironmentFile=).
