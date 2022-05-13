From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't allow user paths in `linkFarm`
Date: Fri, 13 May 2022 15:35:43 +0000
Message-ID: <172569.c1126186115@nixpkgs.nixlore.dev>
In-Reply-To: <172569@nixpkgs.nixlore.dev>
References: <172569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172569#issuecomment-1126186115
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works, if that's your question:
```nix
let pkgs = import ./. {}; in
pkgs.linkFarm "test" [
  { name = "foo"; path = builtins.path { path = ./README.md; }; }
]
```

The result looks like this:
```
lrwxrwxrwx 1 root root 53 Jan  1  1970 /nix/store/wpdgjvcm1rljm1c2jh2cyi6knpcgpwpd-test/foo -> /nix/store/9rqwjskbbgbflrpyhzi6rak2j7jspr5f-README.md
```
