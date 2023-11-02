From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js: module init, zwave-js-server: init at 1.33.0
Date: Thu, 02 Nov 2023 08:13:51 +0000
Message-ID: <230380.rc1379730184@nixpkgs.nixlore.dev>
In-Reply-To: <230380.rc1379431213@nixpkgs.nixlore.dev>
References: <230380@nixpkgs.nixlore.dev> <230380.rc1379431213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230380#discussion_r1379730184
X-GitHub-Login: graham33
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

Make sense, it turns out that fortunately the server ignores the serialPort passed if `--mock-driver` is passed, so no logic was needed in the end!
