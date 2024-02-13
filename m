From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flake: set up NIX_PATH and system flake registry automatically
Date: Tue, 13 Feb 2024 15:48:06 +0000
Message-ID: <254405.c1941840113@nixpkgs.nixlore.dev>
In-Reply-To: <254405@nixpkgs.nixlore.dev>
References: <254405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254405#issuecomment-1941840113
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't test this PR specifically, but I do have my config set up to point `nixpkgs` in the registry at my flake's nixpkgs input. And this does cause a surprising issue where if you create new flakes (maybe for a specific project), then if they use the `nixpkgs` registry alias, the lockfile will reference the store path rather than the github URL for nixpkgs.

This happens, for instance, with the default flake template:

```
$ cd $(mktemp -d)
$ nix flake init
$ nix build
warning: creating lock file '/tmp/tmp.cqX16SmdSg/flake.lock'
$ cat flake.lock
{
  "nodes": {
    "nixpkgs": {
      "locked": {
        "lastModified": 1707743206,
        "narHash": "sha256-AehgH64b28yKobC/DAWYZWkJBxL/vP83vkY+ag2Hhy4=",
        "path": "/nix/store/qn2bp2ipwdfsv5a4fp8sdk6kmibxhvsw-source",
        "rev": "2d627a2a704708673e56346fcb13d25344b8eaf3",
        "type": "path"
      },
      "original": {
        "id": "nixpkgs",
        "type": "indirect"
      }
    },
    "root": {
      "inputs": {
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}
```

I'm not sure if `nix flake update` will then use the registry alias or the path in the lockfile. Either of those seem undesirable in different ways. But if it uses the path in the lockfile, then overriding the registry alias by default for flake-based systems will probably cause surprising behavior for folks that create new flakes that don't specify a nixpkgs input explicitly.
