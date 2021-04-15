From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.sdk_5_0: 5.0.200 -> 5.0.202 and fix build failure of `osu-lazer` and `ryujinx`
Date: Thu, 15 Apr 2021 16:47:17 +0000
Message-ID: <119456.c820576200@nixpkgs.nixlore.dev>
In-Reply-To: <119456@nixpkgs.nixlore.dev>
References: <119456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119456#issuecomment-820576200
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 
The issue is that scripts using `nix-shell` as interpreter, cannot easily use current in-tree packages. Even though you checkout master branch, `nix-shell` still resolves `nixpkgs` from NIX_PATH to get packages like `dotnet-sdk_5`, which has different behaviors with the one in master. (Note that running script inside a nix-shell doesn't help, because the inner always overrides the outer)

Currently I:
1. Manually run `nix-shell -p 'with import ./. {}; [ /* ... */ ]'` to import nixpkgs from current directory.
2. Temporarily remove these `nix-shell` shebangs from scripts, or they will override outer nix-shell.
3. Run update script to do a pdate.
4. Revert shebang changes of scripts.

I think this workflow should be automatic when update script depends on in-tree packages.
But I cannot find a better way than `exec` itself in the script.

BTW: The update script is not the main part of this PR. As they are reverted now, I hope this PR can be merged soon.
