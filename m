From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] GNOME staging updates
Date: Tue, 06 Dec 2022 23:32:40 +0000
Message-ID: <204383.c1340157212@nixpkgs.nixlore.dev>
In-Reply-To: <204383@nixpkgs.nixlore.dev>
References: <204383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204383#issuecomment-1340157212
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

87e2db4486d96d34eeb365ad5ca9f62837842899 `tracker: 3.4.1 → 3.4.2` does not build on `staging`:

```
$ nix build --no-link -f. tracker -L
...
tracker> patching file tests/libtracker-sparql/tracker-serialize-test.c
tracker> Reversed (or previously applied) patch detected!  Assume -R? [n]
tracker> Apply anyway? [n]
tracker> Skipping patch.
```

Reverting d7a9f5f001ea6a93389453d4e071ab340603fff0 `tracker: backport fixes for SQLite 3.40` locally helps to get it back.
