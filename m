From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: add warning to actions with writeable GITHUB_TOKEN
Date: Mon, 21 Mar 2022 04:37:33 +0000
Message-ID: <164880.c1073478762@nixpkgs.nixlore.dev>
In-Reply-To: <164880@nixpkgs.nixlore.dev>
References: <164880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164880#issuecomment-1073478762
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't really think about that since I just look at the diffs but it does seem there's actually a few that don't have `permissions: read-all` that get triggered `on: pull_request*`:

`ckie@cookiemonster ~/git/nixpkgs -> rg pull_request .github --files-with-matches | sed -e 's/^/- [ ] \`/' | sed -e 's/$/\`/'`

- [x] `.github/workflows/manual-nixpkgs.yml`
- [x] `.github/workflows/manual-nixos.yml`
- [ ] `.github/workflows/basic-eval.yml`
- [ ] `.github/workflows/no-channel.yml`
- [ ] `.github/workflows/labels.yml`
- [x] `.github/workflows/nixos-manual.yml`
- [x] `.github/workflows/editorconfig.yml`
- [x] `.github/workflows/pending-set.yml`
- [x] `.github/workflows/backport.yml`
