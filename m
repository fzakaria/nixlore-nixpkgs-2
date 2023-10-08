From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: coreutils on darwin
Date: Sun, 08 Oct 2023 20:39:06 +0000
Message-ID: <259731.c1752156496@nixpkgs.nixlore.dev>
In-Reply-To: <259731@nixpkgs.nixlore.dev>
References: <259731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259731#issuecomment-1752156496
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is happening because nix-env uses `pname/name` instead of attrpaths (one of the reasons why nix-env is bad and should not be used), the fix is to add some identifier to the `pname/name`.

Hiding the attrset for unsupported platforms wouldn't fix the issue because nix-env would still use the packages from there on the supported platforms.
