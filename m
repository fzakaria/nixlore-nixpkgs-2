From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish shell installed with nix error at startup: "Runtime path not available."
Date: Fri, 04 Aug 2023 21:45:21 +0000
Message-ID: <247228.c1666210103@nixpkgs.nixlore.dev>
In-Reply-To: <247228@nixpkgs.nixlore.dev>
References: <247228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247228#issuecomment-1666210103
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you try removing `/tmp/fish.`?

Is `XDG_RUNTIME_DIR` set in your environment? If so, to what?

Can you try running `XDG_RUNTIME_DIR=$(mktemp -d) fish`?

Looks like this error happens when it 1) can't get your user's login name from the information returned by `getpwuid(geteuid())`; or 2) it can't `mkdir` the tempdir, `lstat` the tempdir, the tempdir is not a directory, the tempdir is not owned by the user, or the permissions are not what it expects (I'm no C(++) expert, but it looks like they want the directory to not be RWX by group or others).
