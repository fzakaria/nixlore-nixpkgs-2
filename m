From: "stackshadow" <stackshadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-server: init code-server-module
Date: Mon, 30 Aug 2021 15:51:05 +0000
Message-ID: <135601.rc698604131@nixpkgs.nixlore.dev>
In-Reply-To: <135601.rc698036078@nixpkgs.nixlore.dev>
References: <135601@nixpkgs.nixlore.dev> <135601.rc698036078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135601#discussion_r698604131
X-GitHub-Login: stackshadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/code-server.nix b/nixos/modules/services/web-apps/code-server.nix
> @@ -0,0 +1,109 @@
> [...]
> +        defaultText = "pkgs.code-server";
> +        description = "Which code-server derivation to use";
> +        type = types.package;
> +      };
> +
> +      packages = mkOption {
> +        default = [ ];
> +        defaultText = "[]";

Well, its really needed for usage of code-server.
Problem is, that code-server is started by systemd. Lets say we would like to develop in go ( i do this in my day to day job ) problem is, that code-server is started by systemd. In the env of systemd there is no PATH to the `go` binary, even if its installed as system-package in nixos. Thats why i use the `path` option in the systemd-service. 
I was thinking if i can use `environment.systemPackages` for that :thinking:
