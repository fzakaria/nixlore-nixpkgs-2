From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js: module init, zwave-js-server: init at 1.33.0
Date: Wed, 01 Nov 2023 23:38:19 +0000
Message-ID: <230380.rc1379431213@nixpkgs.nixlore.dev>
In-Reply-To: <230380.patch.b2fccae80913@nixpkgs.nixlore.dev>
References: <230380@nixpkgs.nixlore.dev> <230380.patch.b2fccae80913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230380#discussion_r1379431213
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/zwave-js.nix b/nixos/modules/services/home-automation/zwave-js.nix
> @@ -0,0 +1,147 @@
> [...]
> +      description = "Z-Wave JS Server";
> +      serviceConfig = {
> +        ExecStartPre = ''
> +          /bin/sh -c "${pkgs.jq}/bin/jq -s '.[0] * .[1]' ${configFile} ${cfg.secretsConfigFile} > ${mergedConfigFile}"
> +        '';
> +        ExecStart = ''
> +          ${cfg.package}/bin/zwave-server --config ${mergedConfigFile} --port ${toString cfg.port} ${cfg.serialPort} ${escapeShellArgs cfg.extraFlags}
> +        '';

```suggestion
        ExecStart = lib.concatStringsSep " " ['
          "${cfg.package}/bin/zwave-server"
          "--config ${mergedConfigFile}"
          "--port ${toString cfg.port}"
          (lib.optionalString (!builtins.elem "--mock-driver" cfg.extraFlags) cfg.serialPort)
          (escapeShellArgs cfg.extraFlags)
        ];
```

I think handling the commandline as a list makes it easier to put logic into it.

If needed the serialPort passing could be made conditional like that.
