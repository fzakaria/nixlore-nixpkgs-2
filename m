From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Finally handle wrappers correctly to make them invisible to applications
Date: Thu, 16 Dec 2021 13:36:42 +0000
Message-ID: <150841.c995825372@nixpkgs.nixlore.dev>
In-Reply-To: <150841@nixpkgs.nixlore.dev>
References: <150841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150841#issuecomment-995825372
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pennae thanks for the clarification. And indeed, it's something to keep in mind that it might work, or semi-work while today it either works (bash) or crash completely. As far as I know I see only two solutions to this problem:
1. either prepend to each script a language-dependent code that setups the environment variables (and fallback when the language is not known to a generic method)
2. or to patch all interpreters bash/python/... to make sure that `bash myprogram my arg` internally calls `./myprogram my arg` if `./myprogram` is patched (or, simpler, if it is an executable). It may be easier to apply that solution since this patch would more or less be identical for all interpreters. It would also make the `nix-shell` shebang usable even with `bash myfile`. But I'm not sure if this can have other problems. In particular we need to make sure that the interpreter can detect if a patch was already applied (for instance using an environment variable) to avoid infinite loop where bash calls bash that calls bash...

But considering the above discussion it may also never cause any troubles...
