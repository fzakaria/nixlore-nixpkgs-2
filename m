From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Sun, 17 Sep 2023 12:13:38 +0000
Message-ID: <224366.c1722463646@nixpkgs.nixlore.dev>
In-Reply-To: <224366@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#issuecomment-1722463646
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't taken the time to build anki's master branch, but at least my rebased ankisyncd still works with current anki releases so I've opened https://github.com/ankicommunity/anki-sync-server-rs/pull/76/ to prepare this side.

Unfortunately I can't get it to build in nixpkgs (tested building manually)... And anki will have the same problem whenever someone tries to update it, because our cargo vendoring script makes a link for each crate we depend on as $crate-$version and the latest anki depends on two different csv-core v0.1.10:
```
├── csv v1.1.6 (https://github.com/ankitects/rust-csv.git?rev=1c9d3aab6f79a7d815c69f925a46a4590c115f90#1c9d3aab)
│   ├── csv-core v0.1.10 (https://github.com/ankitects/rust-csv.git?rev=1c9d3aab6f79a7d815c69f925a46a4590c115f90#1c9d3aab)
├── fsrs-optimizer v0.1.0 (https://github.com/open-spaced-repetition/fsrs-optimizer-rs?rev=e0b15cce555a94de6fdaa4bf1e096d19704a397d#e0b15cce)
│   ├── burn v0.9.0 (https://github.com/burn-rs/burn.git?rev=36446e8d35694a9158f97e85e44b84544b8c4afb#36446e8d)
│   │   ├── burn-core v0.9.0 (https://github.com/burn-rs/burn.git?rev=36446e8d35694a9158f97e85e44b84544b8c4afb#36446e8d)
│   │   │   ├── burn-dataset v0.9.0 (https://github.com/burn-rs/burn.git?rev=36446e8d35694a9158f97e85e44b84544b8c4afb#36446e8d)
│   │   │   │   ├── csv v1.2.2
│   │   │   │   │   ├── csv-core v0.1.10
```

So we'll either need to patch anki to depend on another version of csv (had a look at the anki patch and we can't drop it, but we can just have it change the csv-core version so it doesn't collide), or teach buildRustPackages' cargo-vendor-dir to deal with duplicate crates name/version pairs if one is a git repo...

So, yeah, this is more work than expected but work we'll have to do for anki at some point anyway so my opinion hasn't really changed; I'm done for this weekend but I'll eventually have another look if no-one beats me to it.
