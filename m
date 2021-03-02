From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claws-mail-gtk3: re-enable fancy plugin
Date: Tue, 02 Mar 2021 18:05:46 +0000
Message-ID: <114871.c789102436@nixpkgs.nixlore.dev>
In-Reply-To: <114871@nixpkgs.nixlore.dev>
References: <114871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114871#issuecomment-789102436
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114871` at e5c38a07 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- claws-mail <https://gist.github.com/99c688a394aea98928af2138872081bc>
- claws-mail-gtk3 <https://gist.github.com/ef5a31031547f5540585a1da0f2bf11f>

  3 suggestions:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`configureFlags` cannot contain spaces, please use `configureFlagsArray` in Bash.

Near pkgs/applications/networking/mailreaders/claws-mail/default.nix:151:3:
```
    |
151 |   configureFlags =
    |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/mailreaders/claws-mail/default.nix:128:15:
```
    |
128 |   patches = [ ./mime.patch ];
    |               ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/mailreaders/claws-mail/default.nix:176:5:
```
    |
176 |     license = licenses.gpl3;
    |     ^
```
