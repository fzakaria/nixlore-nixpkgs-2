From: "13k" <13k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-support/fetchgit: fails with repository containing submodules when enabling `leaveGitDir` and `fetchSubmodules`
Date: Sat, 19 Aug 2023 19:56:29 +0000
Message-ID: <240797.c1685094283@nixpkgs.nixlore.dev>
In-Reply-To: <240797@nixpkgs.nixlore.dev>
References: <240797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240797#issuecomment-1685094283
X-GitHub-Login: 13k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested with

```nix
  pname = "rubyfmt";
  version = "0.9.5";

  src = fetchFromGitHub {
    owner = "fables-tales";
    repo = "rubyfmt";
    rev = "v${version}";
    leaveDotGit = true;
    fetchSubmodules = true;
    hash = lib.fakeHash;
  };
```

and it worked.

The repository in question [uses `git` to determine revisions at build time](https://github.com/fables-tales/rubyfmt/blob/46e08ebde71f5e816bdde0065c5100f33ee638a7/librubyfmt/build.rs#L231-L232) and even [updates submodules manually](https://github.com/fables-tales/rubyfmt/blob/46e08ebde71f5e816bdde0065c5100f33ee638a7/librubyfmt/build.rs#L42-L43), which triggers the bug in `nix-prefetch-git`.

I wasn't sure what's the best practice when dealing with projects relying on git to build correctly and since it's hardcoded in that project's build script with no trivial solution (like setting an env var or passing a CLI flag), I was actually trying to build it as-is.

Now that I see #215651 landed, my question was answered: just patch it out.

Anyway, the bug still exists and it seems #249733 works for this specific repository, even with all the `git` shenanigans at build time.

Thanks @Aleksanaa @domenkozar
