From: "Prillan" <Prillan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cozy: remove
Date: Thu, 13 Jan 2022 21:17:43 +0000
Message-ID: <154903.c1012522768@nixpkgs.nixlore.dev>
In-Reply-To: <154903@nixpkgs.nixlore.dev>
References: <154903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154903#issuecomment-1012522768
X-GitHub-Login: Prillan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think removing it makes sense. Perhaps moving it and updating python-aliases.nix to mentioned that it was moved instead? (If it being in `python*Packages` is the issue here)

This works today, and breaking it without a way to fix it for end users is not good:
```
$ nix shell nixpkgs#python3Packages.cozy -c cozy -h
usage: cozy [-h] [-S FILE] [-R] [-t N] [-s] [-p P] [--java FILE.java] [--unboxed] [--c++ FILE.h] [--use-qhash]
            [--enforce-well-formed-state-var-boundaries] [--verbose] [--save-solver-testcases PATH]
            [--collection-depth N] [--quantified-encoding] [--skip-stateless-synthesis]
            [--update-numbers-with-deltas] [--no-invariant-preservation-check] [--checked-simplification]
            [--no-deduplicate-subqueries] [--profile] [--no-acceleration-rules] [--eliminate-vars] [--incremental]
            [--no-allow-conditional-state] [--allow-peels] [--allow-big-sets] [--allow-big-maps]
            [--no-allow-int-arith-state] [--nice-children] [--log-dir LOG_DIR] [--save-failed-codegen-inputs PATH]
            [--checkpoint-prefix CHECKPOINT_PREFIX] [--cse]
            [file]

Data structure synthesizer.
[..]
```

Also, why is it bad that it's not on PyPI? I don't understand that argument
