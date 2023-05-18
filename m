From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: 23.03 -> 23.05
Date: Thu, 18 May 2023 14:07:25 +0000
Message-ID: <232621.c1553114922@nixpkgs.nixlore.dev>
In-Reply-To: <232621@nixpkgs.nixlore.dev>
References: <232621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232621#issuecomment-1553114922
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

helix tries to do this at build time, that is correct. They have changed their build process to fail (the build would require _many_ inputs) without this being set. They also have `HELIX_DISABLE_AUTO_GRAMMAR_BUILD` set in the [upstream nix package](https://github.com/helix-editor/helix/blob/master/flake.nix#L135).
If you have a better solution, I am happy to accept it. In the past we used the release archive to have bundled grammar files. ~~I haven't checked yet if they changed that too, so it doesn't contain them anymore.~~ Update: The grammar files aren't included anymore in the release tarball.
