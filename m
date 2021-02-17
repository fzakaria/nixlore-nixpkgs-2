From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechatScripts.multiline: init at 0.6.3
Date: Wed, 17 Feb 2021 14:15:49 +0000
Message-ID: <111914.c780585132@nixpkgs.nixlore.dev>
In-Reply-To: <111914@nixpkgs.nixlore.dev>
References: <111914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111914#issuecomment-780585132
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 111914` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- weechatScripts.multiline

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

weechatScripts.multiline:

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/irc/weechat/scripts/multiline/default.nix:26:3:
```
   |
26 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/irc/weechat/scripts/multiline/default.nix:18:5:
```
   |
18 |     (substituteAll {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
