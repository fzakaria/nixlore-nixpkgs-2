From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki-bin: set correct name and version for derivation
Date: Sat, 25 Feb 2023 09:12:47 +0000
Message-ID: <218162.c1445037492@nixpkgs.nixlore.dev>
In-Reply-To: <218162@nixpkgs.nixlore.dev>
References: <218162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218162#issuecomment-1445037492
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't believe, that is necessary as the version can be seen from with in Anki setting itself.

@mahmoudk1000 It is important that the version is visible from the derivation, since it is used in things like `nix search`:

```console
$ nix search nixpkgs anki
* legacyPackages.x86_64-linux.anki (2.1.15)
  Spaced repetition flashcard program

* legacyPackages.x86_64-linux.anki-bin
  Spaced repetition flashcard program
```

You can see that when searching against current `master`, the version for `anki-bin` is not visible.

When when searching against this PR, the version is now visible:

```console
$ nix search ./. anki
* legacyPackages.x86_64-linux.anki (2.1.15)
  Spaced repetition flashcard program

* legacyPackages.x86_64-linux.anki-bin (2.1.60)
  Spaced repetition flashcard program
```

> the indentation is heavily edited

Yeah, the indentation is heavily edited because I changed how the derivation was written.  (The diff on GitHub doesn't directly make this obvious though.  If you do a side-by-side view, it is more obvious what is going on.)
