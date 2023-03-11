From: "iivvaannxx" <iivvaannxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turbo: 1.7.0 -> 1.8.1
Date: Sat, 11 Mar 2023 17:47:31 +0000
Message-ID: <217476.c1464962218@nixpkgs.nixlore.dev>
In-Reply-To: <217476@nixpkgs.nixlore.dev>
References: <217476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217476#issuecomment-1464962218
X-GitHub-Login: iivvaannxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you both @dlip @mausch! I ended up exporting the environment variable and it worked. However, and I don't know why, if i run `which turbo` and `echo $TURBO_BINARY_PATH` they show exactly the same output, so it seems it wasn't actually using the `node_modules` binary. Even though, exporting the environment variable worked. Now the dev servers can start.

But, I get this rare warning:

```
failed to contact turbod. Continuing in standalone mode: connection to turbo daemon process failed. Please ensure the following:
        - the process identified by the pid in the file at /tmp/nix-shell.uhUxl2/turbod/d85cf2e7a4fada2b/turbod.pid is not running, and remove /tmp/nix-shell.uhUxl2/turbod/d85cf2e7a4fada2b/turbod.pid
        - check the logs at /home/ivan/.local/share/turborepo/logs/d85cf2e7a4fada2b-Portfolio.log
        - the unix domain socket at /tmp/nix-shell.uhUxl2/turbod/d85cf2e7a4fada2b/turbod.sock has been removed
        You can also run without the daemon process by passing --no-daemon
```

Which i am not sure what it means (I'm quite new using `turborepo`). And a little below, on the workspaces logs I get:

```
docs:dev: ready - started server on 0.0.0.0:3001, url: http://localhost:3001
web:dev: ready - started server on 0.0.0.0:3000, url: http://localhost:3000
web:dev: npm ERR! code ENOWORKSPACES
web:dev: npm ERR! This command does not support workspaces.
web:dev: 
web:dev: npm ERR! A complete log of this run can be found in:
web:dev: npm ERR!     /home/ivan/.npm/_logs/2023-03-11T17_42_53_315Z-debug-0.log
docs:dev: npm ERR! code ENOWORKSPACES
docs:dev: npm ERR! This command does not support workspaces.
docs:dev: 
docs:dev: npm ERR! A complete log of this run can be found in:
docs:dev: npm ERR!     /home/ivan/.npm/_logs/2023-03-11T17_42_53_326Z-debug-0.log
```

So it seems that something is not going as it should be. If I can't fix this I can workaround it using Docker to run the development environment but I would like to use my system. Also, if this shouldn't be here, tell me where I should ask it and I will do it straight away.
