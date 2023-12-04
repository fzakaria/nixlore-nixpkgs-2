From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: add `enableAgentMode` option
Date: Mon, 04 Dec 2023 15:19:26 +0000
Message-ID: <226923.rc1414060721@nixpkgs.nixlore.dev>
In-Reply-To: <226923.patch.5c6c35d0f807@nixpkgs.nixlore.dev>
References: <226923@nixpkgs.nixlore.dev> <226923.patch.5c6c35d0f807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226923#discussion_r1414060721
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -62,15 +62,16 @@ let
> [...]
>      }"
>      "--web.listen-address=${cfg.listenAddress}:${builtins.toString cfg.port}"
> -    "--alertmanager.notification-queue-capacity=${toString cfg.alertmanagerNotificationQueueCapacity}"
> -  ] ++ optional (cfg.webExternalUrl != null) "--web.external-url=${cfg.webExternalUrl}"
> +  ] ++ optional (cfg.enableAgentMode != true) "--alertmanager.notification-queue-capacity=${toString cfg.alertmanagerNotificationQueueCapacity }"
> +    ++ optional (cfg.enableAgentMode != true) "--storage.tsdb.path=${workingDir}/data/"
> +    ++ optional (cfg.enableAgentMode == true) "--enable-feature=agent"
> +    ++ optional (cfg.webExternalUrl != null) "--web.external-url=${cfg.webExternalUrl}"

```suggestion
  ] ++ optional (!(cfg.enableAgentMode)) "--alertmanager.notification-queue-capacity=${toString cfg.alertmanagerNotificationQueueCapacity }"
    ++ optional (!(cfg.enableAgentMode)) "--storage.tsdb.path=${workingDir}/data/"
    ++ optional (cfg.enableAgentMode) "--enable-feature=agent"
    ++ optional (cfg.webExternalUrl != null) "--web.external-url=${cfg.webExternalUrl}"
```
