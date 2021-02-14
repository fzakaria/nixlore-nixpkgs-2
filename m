From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: Ignore empty commits in update.py
Date: Sun, 14 Feb 2021 17:42:39 +0000
Message-ID: <113126.r590069241@nixpkgs.nixlore.dev>
In-Reply-To: <113126@nixpkgs.nixlore.dev>
References: <113126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113126#pullrequestreview-590069241
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds right to me but I can't test it because GitPython has a parse problem with my index:
```
Traceback (most recent call last):
  File "./pkgs/misc/vim-plugins/update.py", line 568, in <module>
    main()
  File "./pkgs/misc/vim-plugins/update.py", line 544, in main
    commit(nixpkgs_repo, "vimPlugins: update", [args.outfile])
  File "./pkgs/misc/vim-plugins/update.py", line 506, in commit
    repo.index.add([str(f.resolve()) for f in files])
  File "/nix/store/v0q2z7wxcfpv8jlhs318mlj07ipikb2j-python3.8-GitPython-3.1.13/lib/python3.8/site-packages/git/index/base.py", line 791, in add
    self.entries[(entry.path, 0)] = IndexEntry.from_base(entry)
  File "/nix/store/7qvw47z6qx6wvgqsyi68imlb1l8mdqas-python3.8-gitdb-4.0.5/lib/python3.8/site-packages/gitdb/util.py", line 253, in __getattr__
    self._set_cache_(attr)
  File "/nix/store/v0q2z7wxcfpv8jlhs318mlj07ipikb2j-python3.8-GitPython-3.1.13/lib/python3.8/site-packages/git/index/base.py", line 128, in _set_cache_
    self._deserialize(stream)
  File "/nix/store/v0q2z7wxcfpv8jlhs318mlj07ipikb2j-python3.8-GitPython-3.1.13/lib/python3.8/site-packages/git/index/base.py", line 157, in _deserialize
    self.version, self.entries, self._extension_data, _conten_sha = read_cache(stream)
  File "/nix/store/v0q2z7wxcfpv8jlhs318mlj07ipikb2j-python3.8-GitPython-3.1.13/lib/python3.8/site-packages/git/index/fun.py", line 185, in read_cache
    version, num_entries = read_header(stream)
  File "/nix/store/v0q2z7wxcfpv8jlhs318mlj07ipikb2j-python3.8-GitPython-3.1.13/lib/python3.8/site-packages/git/index/fun.py", line 165, in read_header
    assert version in (1, 2)
AssertionError
```
