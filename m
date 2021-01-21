From: "kevingriffin" <kevingriffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: native environment
Date: Thu, 21 Jan 2021 12:21:07 +0000
Message-ID: <108947.c764606272@nixpkgs.nixlore.dev>
In-Reply-To: <108947@nixpkgs.nixlore.dev>
References: <108947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108947#issuecomment-764606272
X-GitHub-Login: kevingriffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure. I'll note that `env` reports the path as being set correctly, which is very strange. Can you build a system against this and see if you see the same thing?

fish: https://gist.github.com/kevingriffin/ec289a13ed6176f96e4b9f9e1d250637
bash: https://gist.github.com/kevingriffin/49116566a3c91bc99a8e01d27b2a9676

edit: actually, no, `env` does show the extra spaces.

Looks like it's this:

```bash
/etc/fish
❯ set -gx BAZ_PATH "a:b"

/etc/fish
❯ echo $BAZ_PATH
a b

/etc/fish
❯ set -gx TEST_PATH "$HOME"'/.nix-defexpr/channels'(test -n "$BAZ_PATH" && echo :$BAZ_PATH || echo)

/etc/fish
❯ echo $TEST_PATH
/home/kevin/.nix-defexpr/channels a  b
```

The problem being that `echo` on a colon-delimited list ending in `PATH` in fish will print with spaces, which are then getting colons added to the end, which ends up making a list with extra spaces where the delimiters first were.
