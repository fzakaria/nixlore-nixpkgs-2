From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gitignoreSource` fails with `nix/master` with flakes due to "The path ~/.gitconfig can not be resolved in pure mode"
Date: Wed, 29 Jun 2022 13:35:17 +0000
Message-ID: <179172.c1169989269@nixpkgs.nixlore.dev>
In-Reply-To: <179172@nixpkgs.nixlore.dev>
References: <179172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179172#issuecomment-1169989269
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which would result in yet another error message, which might even harder to explain.

I wouldn't expect so. I would assume that `gitignoreSource` does something like `if builtins.pathExists ~/.gitignore then builtins.readFile ~/.gitignore else ""` (to account for a missing `~/.gitignore`). And that would work just right in pure eval mode because the `pathExists` call would simply return `false`
