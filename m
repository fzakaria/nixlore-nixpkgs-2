From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build any nodePackages_latest package: ENOTCACHED
Date: Thu, 21 Jul 2022 20:28:11 +0000
Message-ID: <132456.c1191902506@nixpkgs.nixlore.dev>
In-Reply-To: <132456@nixpkgs.nixlore.dev>
References: <132456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132456#issuecomment-1191902506
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lilyinstarlight Thanks for your help. Regardless of whether I use `pnpm.override` or `pnpm.overrideAttrs`, the `pnpm` executable doesn't appear in my Nix shell:

```sh
bash-5.1$ pnpm
pnpm: command not found
bash-5.1$ which pnpm
bash-5.1$ 
```

To be clear, I believe that `pnpm` is being built correctly, and doesn't even require the `dontNpmInstall` in the first place, it's just that the binary isn't being installed in the derivation's `bin/` directory. My issue is perhaps more germane to https://github.com/NixOS/nixpkgs/issues/145432, though it's not clear to me whether these 2 issues have the same root cause.
