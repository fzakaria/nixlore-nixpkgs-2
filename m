From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mpvScripts.{blacklistExtensions, seekTo}: Init at unstable-2022-10-02
Date: Tue, 21 Mar 2023 11:22:58 +0000
Message-ID: <219349.c1477665830@nixpkgs.nixlore.dev>
In-Reply-To: <219349@nixpkgs.nixlore.dev>
References: <219349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219349#issuecomment-1477665830
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You do not need to use `let` to define `src` and `version`.

Yes, I did that because I was considering packaging more scripts from the same repo, in which case factoring out `src` and `version` is useful.

> Additionally, there were several unused arguments including `fetchpatch`, `python3`, and `nix-update-script`.

Thanks, I missed this while cleaning up.

> Since we only need one file from the repository, we could use a sparse checkout. However, the repository is quite small so I'm unsure if it's worth the effort.

Same (unsure it's worth the effort) ; I also considered fetching that one file directly from Github from a link like so:
```
https://github.com/occivink/mpv-scripts/raw/${commit}/scripts/seek-to.lua
```

All in all, it still seemed excessive given the smallness of the repo, and the maintainability aspects.

> If a package is not a release but a commit from a repository, then the version attribute must be the date of that (fetched) commit. The date must be in "unstable-YYYY-MM-DD" format. See https://nixos.org/manual/nixpkgs/unstable/#sec-package-naming for reference.

OK, I looked for something like that in the reference but didn't think to check under "package naming" for version naming conventions :sweat_smile:
