From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Add find and findSuffix to lib.filesystem
Date: Fri, 26 Aug 2022 12:54:00 +0000
Message-ID: <188354.c1228452131@nixpkgs.nixlore.dev>
In-Reply-To: <188354@nixpkgs.nixlore.dev>
References: <188354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188354#issuecomment-1228452131
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you provide a use case? (One where you'd need to find files at eval time.)

One use case I have right now, is iterating over all `.csv` files in a directory and calling a function I've made called `mkJournal` on each one of them. This means all I have to do is add a `.csv` file to a directory, and it will create a new derivation and add it to a flake. This would also be quite useful for re-implementing https://github.com/edolstra/nix-make where you have a lot of files with suffixes in them that you want to `find` often in a given source tree.

```
...
      mkJournals = dir:
        let
          csvFiles = findSuffix ".csv" dir;
        in
        builtins.listToAttrs
          (builtins.map
            (csvFile: rec { name = baseNameOf csvFile; value = mkJournal { inherit dir name; }; })
            csvFiles);
...
```
