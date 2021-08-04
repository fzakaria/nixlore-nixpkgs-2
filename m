From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build any nodePackages_latest package: ENOTCACHED
Date: Wed, 04 Aug 2021 13:51:55 +0000
Message-ID: <132456.c892676683@nixpkgs.nixlore.dev>
In-Reply-To: <132456@nixpkgs.nixlore.dev>
References: <132456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132456#issuecomment-892676683
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIUC it fails because nodejs-16_x ships with npm v7, and npm v7 makes substantial changes to the [package-lock.json](https://blog.npmjs.org/post/621733939456933888/npm-v7-series-why-keep-package-lockjson.html)  which conflicts with how [node2nix handles it](https://github.com/svanderburg/node2nix/blob/0c94281ea98f1b17532176106f90f909aa133704/nix/node-env.nix#L261).
I think you can report this issue on https://github.com/svanderburg/node2nix/issues
