From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Specifying multiple pythons results in collision
Date: Mon, 03 Oct 2022 03:36:02 +0000
Message-ID: <194090.c1264889638@nixpkgs.nixlore.dev>
In-Reply-To: <194090@nixpkgs.nixlore.dev>
References: <194090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194090#issuecomment-1264889638
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The conventional solution is to have a `shell.nix` or `flake.nix` with a dev shell for any project you're working on, which should specify the desired python interpreter and packages.

Installing multiple pythons on your system or user path doesn't fit the nix model very well.

If you just want them available to use interactively to test things you could make a wrapper package which only has `$out/bin/python3.x` as a link to the particular python version you want, which would avoid collisions.
