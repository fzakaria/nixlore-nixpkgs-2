From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Thu, 21 Sep 2023 15:21:38 +0000
Message-ID: <241973.c1729803009@nixpkgs.nixlore.dev>
In-Reply-To: <241973@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#issuecomment-1729803009
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can someone give me a hint how to append the log_config option now? Before I had the following:

```nix
        log_config = pkgs.writeText "synapse-log_config.yaml"
          (lib.readFile (pkgs.path + "/nixos/modules/services/matrix/synapse-log_config.yaml") + ''
            loggers:
              synapse.http.matrixfederationclient:
                level: ERROR

            root:
              level: WARN
              handlers: [journal]
          '');
```
