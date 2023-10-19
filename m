From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gns3-server: init
Date: Thu, 19 Oct 2023 11:05:24 +0000
Message-ID: <252790.rc1365317256@nixpkgs.nixlore.dev>
In-Reply-To: <252790.patch.0db5959bd714@nixpkgs.nixlore.dev>
References: <252790@nixpkgs.nixlore.dev> <252790.patch.0db5959bd714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252790#discussion_r1365317256
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gns3-server.nix b/nixos/modules/services/networking/gns3-server.nix
> @@ -0,0 +1,267 @@
> [...]
> +        + " --host ${cfg.host}"
> +        + " --pid /run/gns3/server.pid"
> +        + " --port ${toString cfg.port}"
> +        + lib.optionalString (cfg.log.file != null) " --log ${cfg.log.file}"
> +        + lib.optionalString (cfg.log.debug) " --debug"
> +        + lib.optionalString (cfg.tls.enable) " --ssl"
> +        + lib.optionalString (cfg.tls.certFile != null) " --certfile ${cfg.tls.certFile}"
> +        + lib.optionalString (cfg.tls.keyFile != null) " --certkey ${cfg.tls.keyFile}"

```suggestion
      commandArgs = lib.cli.toGNUCommandLineShell { } {
        inherit (cfg) host port;
        config = "/etc/gns3/gns3_server.conf";
        pid = "/run/gns3/server.pid";
        log = cfg.log.file;
        tls = cfg.tls.enable
        # These are implicitly not set if `null`
        certfile = cfg.tls.certFile;
        certkey = cfg.tls.keyFile;
      };
```
