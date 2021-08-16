From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: better warning and error messages
Date: Mon, 16 Aug 2021 12:47:53 +0000
Message-ID: <134215.c899481865@nixpkgs.nixlore.dev>
In-Reply-To: <134215@nixpkgs.nixlore.dev>
References: <134215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134215#issuecomment-899481865
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think dangling symlinks should be handled the same as in normal derivations, which currently allow them just fine:
```nix
pkgs.runCommand "etc" {} ''
  ln -s /etc $out
''
```

And I think they should be allowed, because:
- If a user wants to create a dangling symlink we should let them. It's up to the user at runtime to make sure it exists and take care of merging it if required. A dangling symlink is kind of the boundary where Nix gives control to the runtime for a specific path
- Symlinks like that are only relevant at runtime, which is commonly outside of Nix's scope. There's nothing in Nix itself that prevents users from using impure library paths, or impure shebang paths, etc. which are very similar in nature to a dangling symlink
