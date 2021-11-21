From: "Prillan" <Prillan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cozy: fix dependency name
Date: Sun, 21 Nov 2021 20:42:21 +0000
Message-ID: <146799.c974892531@nixpkgs.nixlore.dev>
In-Reply-To: <146799@nixpkgs.nixlore.dev>
References: <146799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146799#issuecomment-974892531
X-GitHub-Login: Prillan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `PYTHONPATH` is wrong when entering the `nixpkgs-review` shell:
```
$ echo $PYTHONPATH 
/nix/store/sjmk33x0n4sifz7abj821if8qkid0mdd-python3.9-cozy-2.0a1/lib/python3.9/site-packages:/nix/store/qa57rnfnq4c6q9r3sc2xs4m05rlfcjgg-python3.9-setuptools-57.2.0/lib/python3.9/site-packages:/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/site-packages:/nix/store/q9ki0qhqsn7kmpmmjz330jjrv3hn7l4a-z3-4.8.12-python/lib/python3.9/site-packages:/nix/store/hxvvakrf9q0qyrpm9ry4sr54c6avrf9m-python3.9-ply-3.11/lib/python3.9/site-packages:/nix/store/fy6zyak65vcx73z2snyx4acz5j47485y-python3.9-igraph-0.9.8/lib/python3.9/site-packages:/nix/store/sghhc5813z30nicgi8lc79fkgdxhd78i-python3.9-texttable-1.6.4/lib/python3.9/site-packages:/nix/store/cksaig9xfpl45w2lcz5q7qr7ccrwb7vj-python3.9-oset-0.1.3/lib/python3.9/site-packages:/nix/store/vsq4b9mxr5wam2g9kb72xk5jaiijgqr0-python3.9-ordered-set-4.0.2/lib/python3.9/site-packages:/nix/store/bbwfm77fvjl51zfjf4mws7ki47ad5gh7-python3.9-dictionaries-0.0.2/lib/python3.9/site-packages
```

Running it with no python path outside of that shell works, but not inside it:
```
~/.cache/nixpkgs-review/pr-146799-1/results/python38Packages.cozy/bin/cozy --help
usage: cozy [-h] .......
```

I'm not sure if it's something I've done wrong or if it's a bug in nixpkgs-review.
