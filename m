From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binwalk doesn't build on macOS because of permissions
Date: Tue, 12 Apr 2022 14:48:27 +0000
Message-ID: <168231.c1096829143@nixpkgs.nixlore.dev>
In-Reply-To: <168231@nixpkgs.nixlore.dev>
References: <168231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168231#issuecomment-1096829143
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rough. I think this warrants to disable the check phase entirely on darwin. Do you have a nixpkgs checkout to try that out? You'd need to set `doCheck = !stdenv.isDarwin;` in pkgs/development/python-modules/binwalk/default.nix.
