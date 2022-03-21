From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: build nodejs modules with fetchYarnDeps
Date: Mon, 21 Mar 2022 03:56:58 +0000
Message-ID: <165017.c1073460048@nixpkgs.nixlore.dev>
In-Reply-To: <165017@nixpkgs.nixlore.dev>
References: <165017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165017#issuecomment-1073460048
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Warning messages appear during the build process:
```
[3/5] Linking dependencies...
warning " > react-redux-loading-bar@4.0.8" has incorrect peer dependency "react-redux@^3.0.0 || ^4.0.0 || ^5.0.0".
...
warning: please see https://github.com/whitequark/parser#compatibility-with-ruby-mri.
sh: /build/mastodon-patched/bin/yarn: not found
sh: /build/mastodon-patched/bin/yarn: not found
...
Compiled all packs in /build/mastodon-patched/public/packs
warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
Browserslist: caniuse-lite is outdated. Please run:
npx browserslist@latest --update-db

Why you should do it regularly:
https://github.com/browserslist/browserslist#browsers-data-updating
```
Any idea how to fix these warnings?

If remove `bin/ruby` `yarn` error disappears:
```
warning: please see https://github.com/whitequark/parser#compatibility-with-ruby-mri.
sh: /build/mastodon-patched/bin/yarn: not found
sh: /build/mastodon-patched/bin/yarn: not found
```
Did not include this change in this PR.
