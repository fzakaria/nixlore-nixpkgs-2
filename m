From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: Fix _CS_PATH to include default profile
Date: Tue, 24 Jan 2023 01:36:12 +0000
Message-ID: <94937.c1401290044@nixpkgs.nixlore.dev>
In-Reply-To: <94937@nixpkgs.nixlore.dev>
References: <94937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94937#issuecomment-1401290044
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Non nix-managed tools would most likely be linked agains an external libc.

Do we have a way to query os ? I see `stdenv.isCygwin`, `stdenv.isMips`, `stdenv.isSunOS` but no `stdenv.isNixOS`.

Maybe add this variable in another PR and use it so on non nixos ok we keep impure path but on nixos we can safely remove them.
