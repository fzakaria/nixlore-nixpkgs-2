From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.apecs-physics: fix build on darwin
Date: Wed, 23 Dec 2020 10:00:13 +0000
Message-ID: <107395.c750064810@nixpkgs.nixlore.dev>
In-Reply-To: <107395@nixpkgs.nixlore.dev>
References: <107395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107395#issuecomment-750064810
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonascarpay Judging from this comment, seems like the normal Chipmunk hasn't been really tested on macOS: <https://github.com/NixOS/nixpkgs/blob/179eb032dfdce82e9c0cf1c2edfd531d9ecebab6/pkgs/development/libraries/chipmunk/default.nix#L35>

As far as I understand in `apec-physics` Chipmunk is vendored anyways right?

On darwin the build fails because `ApplicationServices/ApplicationServices.h` is missing on macOS (<https://github.com/NixOS/nixpkgs/pull/107395#issuecomment-749537379>) which is fixed by the mentioned commit by adding that as a build dependency.
