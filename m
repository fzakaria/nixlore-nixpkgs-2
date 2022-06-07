From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] photoprism: init at 220302-0059f429
Date: Tue, 07 Jun 2022 21:29:24 +0000
Message-ID: <170953.rc891725480@nixpkgs.nixlore.dev>
In-Reply-To: <170953.rc890924304@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev> <170953.rc890924304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953#discussion_r891725480
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/photoprism.nix b/nixos/modules/services/web-apps/photoprism.nix
> @@ -0,0 +1,291 @@
> [...]
> +      allowedTCPPorts = [ cfg.port ];
> +    };
> +
> +    users = {
> +      users.${cfg.user} = {
> +        inherit (cfg) group;
> +        home = cfg.dataDir;
> +        createHome = true;

Yup. [`dataDir`'s default value is `/var/lib/photoprism`](https://github.com/NixOS/nixpkgs/pull/170953/files#diff-42774cdc457d8499455b85fe4721e24003e0320bcd4057ce37c1620323b5146cR141).

I think quite a few modules use this pattern (making the chosen data directory also be the service user's home), is it a bad (or outdated) practice?
![image](https://user-images.githubusercontent.com/5727578/172486024-cf8c4cb8-557d-4af0-b863-66e7607eb6a6.png)
![image](https://user-images.githubusercontent.com/5727578/172486340-17fbd689-a22f-480f-8abc-ba0ac9cfdaf5.png)
