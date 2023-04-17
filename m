From: "sebres" <sebres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.fail2ban.bantime-increment: formula vs multipliers
Date: Mon, 17 Apr 2023 13:38:55 +0000
Message-ID: <226631.c1511367610@nixpkgs.nixlore.dev>
In-Reply-To: <226631@nixpkgs.nixlore.dev>
References: <226631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226631#issuecomment-1511367610
X-GitHub-Login: sebres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Either `bantime.formula` or `bantime.multipliers` must be specified.
By default `bantime.formula` is `bantime * (1<<min(bancount,20)) * banfactor`, that also corresponds the multipliers `1, 2, 4, 8, 16 ...` by factor 1.

> And `bantime.formula` is used only when `bantime.increment = false`

No, by disabled `bantime.increment` no ban prolongation would happen at all.
