From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFP: Video DownloadHelper Companion App (vdhcoapp)
Date: Sun, 26 Sep 2021 09:13:05 +0000
Message-ID: <112046.c927265921@nixpkgs.nixlore.dev>
In-Reply-To: <112046@nixpkgs.nixlore.dev>
References: <112046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112046#issuecomment-927265921
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i would recommend [npmlock2nix](https://github.com/nix-community/npmlock2nix) or [nix-npm-buildpackage](https://github.com/serokell/nix-npm-buildpackage) to build the node_modules from the package-lock.json lockfile.
in this case, package-lock.json is missing, and must be generated with `npm install`
(the lockfile should be added to the vdhcoapp repo ...)

> one of the dependencies totally requires going to GitHub

at least npmlock2nix allows to symlink extra files into node_modules
