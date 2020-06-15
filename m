From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Silent runtime error due to not finding LLVMPolly.so
Date: Mon, 15 Jun 2020 11:49:41 +0000
Message-ID: <89954.c644080944@nixpkgs.nixlore.dev>
In-Reply-To: <89954@nixpkgs.nixlore.dev>
References: <89954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89954#issuecomment-644080944
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah right, you'll need to set the `POCL_BUILDING` [environment variable](https://github.com/pocl/pocl/blob/master/doc/sphinx/source/using.rst#tuning-pocl-behavior-with-env-variables) to 1 so it searches for the builtin headers etc from the build directory.

On another note, I did try using your package but it does not seem to import the dependencies into the shell environment at all? What nix-shell command are you using it with?
