From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] New hook: sphinxHook to build documentation into different formats/outputs
Date: Mon, 30 Aug 2021 13:03:26 +0000
Message-ID: <136100.r741622361@nixpkgs.nixlore.dev>
In-Reply-To: <136100@nixpkgs.nixlore.dev>
References: <136100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136100#pullrequestreview-741622361
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- I'm of the opinion we should stick with the standard outputs we have for documentation: `doc`, `devdoc` and `man`.
- The Sphinx hook should exist for every Python interpreter, or it will cause issues when you use it with non-`python3` derivations.
- Could the hook not ensure the files are copied to the "right" place in the worktree, so the multiple-outputs hook will copy the files to the correct `doc`/`devdoc`/`man` output. This way, `sphinxHook.outputs` is not necessary anymore either; it's up to the derivation author to decide whether to use multiple outputs or not.
