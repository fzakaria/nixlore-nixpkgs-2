From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-support/writeTextFile: fix for names with spaces
Date: Mon, 07 Mar 2022 14:27:29 +0000
Message-ID: <162246.c1060745809@nixpkgs.nixlore.dev>
In-Reply-To: <162246@nixpkgs.nixlore.dev>
References: <162246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162246#issuecomment-1060745809
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can read about the various effects of quoting in bash [here](https://mywiki.wooledge.org/Quotes). TLDR, using `"$var"` will *always* pass the contents of `var` to the command as a single unaltered argument. And the `escapeShellArg` function outputs a bash word which, after quote processing, represents the exact nix string that was passed to it.
