From: "yangm97" <yangm97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Mon, 21 Nov 2022 14:51:59 +0000
Message-ID: <197613.c1322182682@nixpkgs.nixlore.dev>
In-Reply-To: <197613@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#issuecomment-1322182682
X-GitHub-Login: yangm97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build appears to be... broken? I've added this to my machine config (which is managed with flakes):

```
            ({ lib, ... }: {
              containers.coder = {
                autoStart = true;
                nixpkgs = nixpkgs-coder;
                config = ({ lib, ... }: {
                  system.stateVersion = "22.11";
                  services.postgresql = {
                    enable = true;
                    ensureDatabases = [
                      "coder"
                    ];
                    ensureUsers = [{
                      name = "coder";
                      ensurePermissions = {
                        "DATABASE \"coder\"" = "ALL PRIVILEGES";
                      };
                    }];
                  };
                  services.coder = {
                    # package = foo.pkgs.coder;
                    enable = true;
                    accessUrl = "http://localhost:3000";
                    postgresqlUrl = "user=coder database=coder host=/run/postgresql sslmode=disable";
                  };
                });
              };
            })
```

Got:

```
file:///build/source/site/node_modules/vite/dist/node/cli.js:438
          throw new CACError(`Unknown option \`${name.length > 1 ? `--${name}` : `-${name}`}\``);
                ^
 
CACError: Unknown option `--offline`
    at Command.checkUnknownOptions (file:///build/source/site/node_modules/vite/dist/node/cli.js:438:17)
    at CAC.runMatchedCommand (file:///build/source/site/node_modules/vite/dist/node/cli.js:636:13)
    at CAC.parse (file:///build/source/site/node_modules/vite/dist/node/cli.js:575:12)
    at file:///build/source/site/node_modules/vite/dist/node/cli.js:817:5
    at ModuleJob.run (node:internal/modules/esm/module_job:193:25)
    at async Promise.all (index 0)
    at async ESMLoader.import (node:internal/modules/esm/loader:530:24)
 
Node.js v18.12.1
```
