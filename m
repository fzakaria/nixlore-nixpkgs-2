From: "lboklin" <lboklin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Veloren
Date: Fri, 04 Dec 2020 12:37:05 +0000
Message-ID: <95226.c738761312@nixpkgs.nixlore.dev>
In-Reply-To: <95226@nixpkgs.nixlore.dev>
References: <95226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95226#issuecomment-738761312
X-GitHub-Login: lboklin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now get another error:
```
[...]
Nothing new to pack.
Updated git hooks.
Git LFS initialized.
fetch: Fetching reference refs/heads/fetchgit
Downloading LFS objects:   0% (0/1), 0 B | 0 B/s^Mbatch request: missing protocol: ""
batch request: missing protocol: ""
batch request: missing protocol: ""
batch request: missing protocol: ""
batch request: missing protocol: ""
batch request: missing protocol: ""
batch request: missing protocol: ""
batch request: missing protocol: ""
batch request: missing protocol: ""
batch request: missing protocol: ""
batch request: missing protocol: ""
batch request: missing protocol: ""
batch request: missing protocol: ""
batch request: missing protocol: ""
batch request: missing protocol: ""
batch request: missing protocol: ""
batch request: missing protocol: ""
batch request: missing protocol: ""
batch request: missing protocol: ""
batch request: missing protocol: ""
batch request: missing protocol: ""
batch request: missing protocol: ""
batch request: missing protocol: ""
batch request: missing protocol: ""
batch request: missing protocol: ""
error: failed to fetch some objects from ''
```
but at least the commands are run.

Edit: `git remote -v` returns nothing, so that's probably the culprit.
Edit2: I'm doing an ugly `git remote add origin ${args.url}`. It's currently doing _something_.
Edit3: Not there yet:
```
[...]
Total 74583 (delta 49981), reused 22648 (delta 0), pack-reused 0
Enumerating objects: 74583, done.
Nothing new to pack.
fatal: not a git repository (or any parent up to mount point /)
Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
```
Edit4: Oops, I think that last one was me accidentally removing `cd $out` from `postFetch`.
