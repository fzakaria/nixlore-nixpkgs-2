From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dangerous race conditions and non-atomic procedures in luksroot.nix HMAC-SHA1 procedure leads to data loss
Date: Fri, 13 Jan 2023 20:13:38 +0000
Message-ID: <210329.c1382341482@nixpkgs.nixlore.dev>
In-Reply-To: <210329@nixpkgs.nixlore.dev>
References: <210329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210329#issuecomment-1382341482
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A witty security expert might tell you that the current implementation is very secure because it makes attackers completely redundant.
However, this isn't quite true, because an attacker might still try to convince you that it was due to a ransomware and ask for bitcoin ;)

On a more serious note, if add + remove isn't secure enough, LUKS has a bigger problem that isn't up to us to fix.
If I may speculate, a possible reason for `luksChangeKey` to exist is the limited number of slots. It'd be a bit bad if you could only change keys at `n-1` utilization.
