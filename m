From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Fix message for `nix build` users as well
Date: Thu, 22 Oct 2020 13:29:11 +0000
Message-ID: <101367.c714494556@nixpkgs.nixlore.dev>
In-Reply-To: <101367@nixpkgs.nixlore.dev>
References: <101367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101367#issuecomment-714494556
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't this more about *flake* than unstable?

As for me it works using non-flake syntax, though fails when using flake syntax:
```
$ NIXPKGS_ALLOW_UNFREE=1 nix build -f '<nixpkgs>' steam
# builds successfully
$ NIXPKGS_ALLOW_UNFREE=1 nix build nixpkgs#steam
# does not
$ NIXPKGS_ALLOW_UNFREE=1 nix build --impure nixpkgs#steam
# does build again
```
