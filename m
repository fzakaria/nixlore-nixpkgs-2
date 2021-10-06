From: "phirsch" <phirsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages: mark packages as broken when generating package sets
Date: Wed, 06 Oct 2021 12:08:19 +0000
Message-ID: <139312.c936111939@nixpkgs.nixlore.dev>
In-Reply-To: <139312@nixpkgs.nixlore.dev>
References: <139312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139312#issuecomment-936111939
X-GitHub-Login: phirsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any chance we could get some automatic verification of package builds, e.g. by automatically trying to build at least all packages touched/introduced by a CRAN package set update?

Background: This time around, I ran into problems with e.g. `httpuv` (now needs `zlib.dev` as additional `buildInput`) and `styler` (requires `doCheck = false;` since it now tries to access the home directory during `.onLoad()`).

These examples are not a big deal to fix, but are likely frustrating, particularly for newcomers. Since these are just random things I happened to run into, I suspect that there are further build failures lurking in `rPackages`.  I feel we should address this essential QA issue if we aim for wider adoption of nix/NixOS for data science. Of course, even checking all updated/new packages would not catch all potential problems — that would require an exhaustive build check of the whole `rPackages` set, but that would require orders of magnitude more CPU cycles…

Any thoughts? Should this / has this been discussed elsewhere? (And, BTW: Thanks @jbedo for providing this latest update in the first place!)
