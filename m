From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Fri, 15 Oct 2021 04:18:43 +0000
Message-ID: <133984.rc729512700@nixpkgs.nixlore.dev>
In-Reply-To: <133984.patch.42da4f78d8b6@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev> <133984.patch.42da4f78d8b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#discussion_r729512700
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -94,105 +138,1212 @@ in
> [...]
> +            '';
> +            type = types.str;
> +            default = "localhost:8080";
> +          };
> +          buildlogs = mkOption {
> +            description = "Path to write build logs.";
> +            type = types.str;
> +            default = "/var/log/sourcehut/buildsrht";

This may not be hooked up correctly with the namespacing/chroot (or not created?):
```
Oct 15 00:17:35 tomberek systemd[4164463]: nginx.service: Failed to set up mount namespacing: /run/systemd/unit-root/var/log/nginx/buildsrht/logs: No such file or directory
Oct 15 00:17:35 tomberek systemd[4164463]: nginx.service: Failed at step NAMESPACE spawning /nix/store/3y447aybrn144hmv3zpiirf6lkakfxv5-unit-script-nginx-pre-start/bin/nginx-pre-start: No such file or directory
```
