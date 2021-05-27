From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mysql: replace initialDatabases, ensureDatabases, and ensureUsers options with activationScripts option
Date: Thu, 27 May 2021 12:47:49 +0000
Message-ID: <107342.c849605233@nixpkgs.nixlore.dev>
In-Reply-To: <107342@nixpkgs.nixlore.dev>
References: <107342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107342#issuecomment-849605233
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because the corresponding sql statements are only executed on first run.

@peterhoeg you're absolutely correct about the `initialScript` option.

@paulreimer additional to the `initialScript` option there are the `ensure*` options (`ensureDatabases`, `ensureUsers`, and `ensurePermissions`). Databases are almost entirely state. You shouldn't try to describe state with `nix`... it often ends poorly. @grahamc offers one example of how this can go bad [here](https://github.com/NixOS/nixpkgs/pull/80447#discussion_r381637434). Once you start needing anything above and beyond a basic, default encoded database, the `ensure*` options *really* show how dangerous they can be. Specifically, if you provision a database for `matrix-synapse` with the `ensureDatabases` option I believe the collate or encoding will be incorrect. If we added the ability to set the encoding or collate in the `ensureDatabases` options what happens when the sysadmin changes the values? We cannot write scripts to automatically change encodings or collate (those are relatively "dangerous" operations and should always have a database backup taken beforehand). We dig deeper and deeper into the rabbit hole of managing state, which we shouldn't do. Hence we end up in a position where `configuration.nix` no longer reflects the state of your system. At this point NixOS doesn't add value and you are arguably no better off than some of the other devops tools that we all think NixOS is better than :wink:.

Does this help answer the question?
