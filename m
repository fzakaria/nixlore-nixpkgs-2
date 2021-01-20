From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Wed, 20 Jan 2021 20:44:19 +0000
Message-ID: <108562.c763920455@nixpkgs.nixlore.dev>
In-Reply-To: <108562@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#issuecomment-763920455
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KarlJoad In general, I think this PR should have only roughly these commits:

```
octave.pkgs: init

Add attributes to passthru of octave, add wrap-octave.nix etc.
```

And then:

```
octave.pkgs.symbolic: init at ...
octave.pkgs.io: init at ...
...
```

When you change something in the design of all of `octave.pkgs`, you can commit that with `--fixup` for the first `octave.pkgs: init` commit, [see this](https://blog.sebastian-daschner.com/entries/git-commit-fixup-autosquash). The same goes for any other later change you do with a certain octave package.

All of the information about how this PR got evolved doesn't have much meaning IMO.
