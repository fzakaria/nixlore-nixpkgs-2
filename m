From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Json Query-All fails on MacOS
Date: Sun, 25 Oct 2020 15:31:30 +0000
Message-ID: <101094.c716166497@nixpkgs.nixlore.dev>
In-Reply-To: <101094@nixpkgs.nixlore.dev>
References: <101094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101094#issuecomment-716166497
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The package name/version/available-platforms/description is different on different platforms? I don't quite follow your trace example. If nix-env or the nix interpreter depends on a substitute trace package for darwin, can't I just point nix-env to the newest/fixed substitute package while it parses the packages available in the `-f` commit?

Depends, technically it certainly can differ.  And we do have cases like
```nix
{
  qt5 =        if stdenv.hostPlatform.isDarwin then qt512 else qt515;
}
```
or more extreme (where the source is too ugly to show here)
```
$ nix eval -f . libiconv.name
"glibc-iconv-2.32"

$ nix eval -f . libiconv.name --argstr system x86_64-darwin
"libiconv-osx-10.12.6"
```
and you ran into a case that was even considered a bug in the expression.

If an evaluation failure doesn't happen too often (on too many commits), I'd suggest you just skip those commits, at least for now.  Generally it happens sometimes that we get commits in nixpkgs master that are broken in some way.

> So the entire .drv has to be built just to get the package name?

Generally no.  Laziness is certainly attempted, but `--json` gives you much more information than the name, so that increases the chance to encounter some error.

I don't know nix-instantiate codebase at all.

> Since it's only the json option that fails, and all I need right now is the pname of the package, is there some other way I can get the pname? (A way without the --json option)

I'm not aware of a way suitable for you.  (Other than `nix-env -qa --json` which might be OK anyway, as explained above.)  Actually I'm personally opposed to using `name` that doesn't parse "correctly" by `builtins.parseDrvName` (typically starting `version` by `"unstable"`, maybe I've missed some other weird style).
