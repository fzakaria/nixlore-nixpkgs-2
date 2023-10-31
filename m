From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js: module init, zwave-js-server: init at 1.33.0
Date: Tue, 31 Oct 2023 22:14:07 +0000
Message-ID: <230380.rc1378212694@nixpkgs.nixlore.dev>
In-Reply-To: <230380.patch.b2fccae80913@nixpkgs.nixlore.dev>
References: <230380@nixpkgs.nixlore.dev> <230380.patch.b2fccae80913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230380#discussion_r1378212694
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/zwave-js.nix b/nixos/modules/services/home-automation/zwave-js.nix
> @@ -0,0 +1,150 @@
> [...]
> +      after = [ "network.target" ];
> +      description = "Z-Wave JS Server";
> +      serviceConfig = {
> +        ExecStartPre = ''
> +          /bin/sh -c "${pkgs.jq}/bin/jq -s '.[0] * .[1]' ${configFile} ${cfg.secretsConfigFile} > ${mergedConfigFile}"
> +        '';
> +        ExecStart = ''
> +          ${cfg.package}/bin/zwave-server --config ${mergedConfigFile} --port ${toString cfg.port} ${cfg.serialPort} ${toString cfg.extraFlags}

```suggestion
          ${cfg.package}/bin/zwave-server --config ${mergedConfigFile} --port ${toString cfg.port} ${cfg.serialPort} ${escapeShellArgs cfg.extraFlags}
```
