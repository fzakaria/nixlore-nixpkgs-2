From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeWrapper doesn't cross-compile to windows
Date: Sun, 23 Apr 2023 07:50:12 +0000
Message-ID: <120726.c1518984250@nixpkgs.nixlore.dev>
In-Reply-To: <120726@nixpkgs.nixlore.dev>
References: <120726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120726#issuecomment-1518984250
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is easy to replace every makeWrapper by makeBinarywrapper just by replacing the function in all-packages.nix.

It turns out makeBinaryWrapper doesn’t work directly out of the box for Windows, for seemingly 2 different reason:

1. there is no setenv function on Windows, but there is some equivalent, that can be quite easily put there.
2. execv seems to behave differently. In particular, it doesn’t seems to pass stdin. I’m trying to make this work with the CreateProcessA functions, but it’s more complicated, and requite generating a string command line where it doesn’t provide a function to convert from argv to an escaped string.

(Turns out execv is not even valid in Windows: https://learn.microsoft.com/en-gb/archive/blogs/twistylittlepassagesallalike/everyone-quotes-command-line-arguments-the-wrong-way)
