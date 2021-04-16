From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tqdm: Fix build on i686 architecture
Date: Fri, 16 Apr 2021 12:45:16 +0000
Message-ID: <119608.r637657271@nixpkgs.nixlore.dev>
In-Reply-To: <119608@nixpkgs.nixlore.dev>
References: <119608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119608#pullrequestreview-637657271
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

* [x] Diff LGTM
* [x] Commits LGTM
* [x] Confirmed that pandas is only used optionally, and only required for tests. https://github.com/tqdm/tqdm/blob/bcce20f771a16cb8e4ac5cc5b2307374a2c0e535/tqdm/std.py#L664-L702
* [ ] Didn't test build due to large rebuild

Since you're touching this anyways, could you consider making a few improvements to the Nix file?
* [ ] Update to latest TQDM: https://github.com/tqdm/tqdm/releases/tag/v4.60.0
* [ ] Add ``pythonImportsCheck = [ "tqdm" ];``
* [ ] Add ``meta.changelog``: https://tqdm.github.io/releases/
* [ ] Change ``pytest_addopts`` to ``disabledTests=[ "perf" ];``, which should be equivalent.

All of the above suggestions could be in a separate commit.
