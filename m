From: "wcole3" <wcole3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-fhs run from nix develop cannot launch terminal or extensions with binaries
Date: Thu, 28 Jul 2022 20:11:03 +0000
Message-ID: <169464.c1198585517@nixpkgs.nixlore.dev>
In-Reply-To: <169464@nixpkgs.nixlore.dev>
References: <169464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169464#issuecomment-1198585517
X-GitHub-Login: wcole3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can add that if instead of specifying vscode-fhs in the environment system packages you specify vscode-with-extensions.override with the extensions explicitly listed, the terminal launches in vscode.  I'm also able to run nix commands inside of the integrated terminal of other projects that were failing due to glibc errors previously so I'd say its a step in the right direction, though managing extensions like this is not the most pleasant.

Not entirely familiar with Nix so if you know of gotchas with this method please let me know.  Obviously, this doesn't address the root issue (since many other related issues exist), but it at least seems to allow vscode to play nicer with Nix.
