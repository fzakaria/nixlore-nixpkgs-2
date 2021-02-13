From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages: generate.sh
Date: Sat, 13 Feb 2021 13:53:10 +0000
Message-ID: <112846.c778622751@nixpkgs.nixlore.dev>
In-Reply-To: <112846@nixpkgs.nixlore.dev>
References: <112846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112846#issuecomment-778622751
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada Can you check the content of that directory: `/nix/store/pr5lnglmrcbbrdl0d2cbgzaln4rk6293-node_node2nix-1.9.0/lib/node_modules/node2nix/nix`? 

There should be a file called: `node-env.nix` in it. Probably, it's missing and as a result it can no longer be copied.

Maybe the package got modified in the Nix store?

You can try garbage collecting it (e.g. by making sure `node2nix` is no longer use by having it in a Nix profile), then run:

```bash
nix-store --delete /nix/store/pr5lnglmrcbbrdl0d2cbgzaln4rk6293-node_node2nix-1.9.0
```

The above command will succeed if node2nix is considered garbage.

Then try installing it again. It will be redeployed from scratch, most likely bringing that missing file back again.
