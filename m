From: "michalrudowicz" <michalrudowicz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install of mercurial aborts with assertion failed (size_ < capacity_) in attr-set.hh
Date: Mon, 22 Feb 2021 07:50:13 +0000
Message-ID: <112465.c783167098@nixpkgs.nixlore.dev>
In-Reply-To: <112465@nixpkgs.nixlore.dev>
References: <112465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112465#issuecomment-783167098
X-GitHub-Login: michalrudowicz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar problem here, when trying to install `profanity`.
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.15-200.fc33.x86_64, Fedora, 33 (KDE Plasma)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(rudowicz): `"nixpkgs-21.05pre271734.aed173ff970"`
 - nixpkgs: `/home/rudowicz/.nix-defexpr/channels/nixpkgs`
```
```
❯ nix-env -i profanity
installing 'profanity-0.10.0'
nix-env: src/libexpr/attr-set.hh:54: void nix::Bindings::push_back(const nix::Attr&): Assertion `size_ < capacity_' failed.
[1]    23341 IOT instruction (core dumped)  nix-env -i profanity
```
