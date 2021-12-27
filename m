From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghidra: init at 10.1.1
Date: Mon, 27 Dec 2021 20:10:38 +0000
Message-ID: <152021.c1001726117@nixpkgs.nixlore.dev>
In-Reply-To: <152021@nixpkgs.nixlore.dev>
References: <152021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152021#issuecomment-1001726117
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been hacking around and found it needs to be added to the _dependencies_ derivation inputs.

That gets it further but then it fails in the fixup of the `fixeddeps` derivation:

```
strip is /nix/store/lark52dswbrjdfvb26qwm320fgrdy71k-cctools-binutils-darwin-949.0.1/bin/strip
patching script interpreter paths in /nix/store/plw0pqgiin6l4jhpgqji91qwr1dqwv4a-ghidra-fixeddeps-10.1.1
automatically fixing dependencies for ELF files
/nix/store/zjbg9bd1ig22q9brykjkidhk8x84bkxk-auto-patchelf-hook/nix-support/setup-hook: line 333: -l: command not found
```
