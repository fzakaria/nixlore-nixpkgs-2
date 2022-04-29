From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python applications propagate python and messes up PATH
Date: Fri, 29 Apr 2022 11:10:36 +0000
Message-ID: <170887.c1113182513@nixpkgs.nixlore.dev>
In-Reply-To: <170887@nixpkgs.nixlore.dev>
References: <170887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170887#issuecomment-1113182513
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell` is a utility for creating a *development environment*. As such it will run hooks. All Python packages propagate the interpreter to the build environment and thereby the hooks. The solution? Use buildEnv or symlinkJoin.
