From: "archseer" <archseer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: stdenv.lib -> lib
Date: Mon, 18 Jan 2021 09:22:26 +0000
Message-ID: <109455.c762110592@nixpkgs.nixlore.dev>
In-Reply-To: <109455@nixpkgs.nixlore.dev>
References: <109455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109455#issuecomment-762110592
X-GitHub-Login: archseer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks in certain places where lib wasn't imported:

```
error: --- UndefinedVarError ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
at: (3:8) in file: /nix/store/qh1497vqx38yl6qcpdgf83jd45i96ahi-source/pkgs/applications/editors/kakoune/plugins/kak-fzf.nix

     2|
     3| assert lib.asserts.assertOneOf "fzf" fzf.pname [ "fzf" "skim" ];
      |        ^
```

https://github.com/NixOS/nixpkgs/blob/3bdf95ceb5660273a01ed2e5be2676487f7e820e/pkgs/applications/editors/kakoune/plugins/kak-fzf.nix#L1-L3
