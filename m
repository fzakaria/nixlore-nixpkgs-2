From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages: update
Date: Tue, 09 Aug 2022 21:32:52 +0000
Message-ID: <185723.c1209917049@nixpkgs.nixlore.dev>
In-Reply-To: <185723@nixpkgs.nixlore.dev>
References: <185723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185723#issuecomment-1209917049
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could you motivate the update ?  we should be able to bump dependencies at anytime but it gives a bit of context.

could you run `nixpkgs-review pr 185723` on it ?
Seems like the basexx bump broke some things:
```
can you 
       > Error: File not found: dist/basexx-0.4.1-1.rockspec
       For full logs, run 'nix log /nix/store/2a206as9wg4fjlmsv85201n9h3lp0z7f-luajit-2.1.0-2022-04-05-basexx-0.4.1-1.drv'.
error: 1 dependencies of derivation '/nix/store/9h3pa1rs2gj2ayg7m382jmlg00b2zpwq-lua5.3-http-0.3-0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yhrar6cgshbxrlsp8q3h1ap5bmwp7gck-lua5.2-http-0.3-0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9d1v5j8y4b5r6895z4m0148lirdjwvpz-lua5.1-http-0.3-0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/f2j7985acjg2aynrhqn9syga45idl2f4-luajit-2.1.0-2022-04-05-http-0.3-0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/0ndpypg3qaypgw56sx0s4b8xiywsv83m-knot-resolver-5.5.1.drv' failed to build
error: 9 dependencies of derivation '/nix/store/8q74grf4v4xd242321gzpjq4lrgq11l0-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v9759qzxcj7d36j6d5v5nyzay0p0297g-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/185723

7 packages marked as broken and skipped:
lua51Packages.digestif lua52Packages.digestif lua52Packages.gitsigns-nvim lua53Packages.gitsigns-nvim luaPackages.digestif luaPackages.gitsigns-nvim luajitPackages.digestif

9 packages failed to build:
knot-resolver lua51Packages.basexx lua51Packages.http luaPackages.basexx luaPackages.http lua53Packages.basexx lua53Packages.http luajitPackages.basexx luajitPackages.http

92 packages built:
```
