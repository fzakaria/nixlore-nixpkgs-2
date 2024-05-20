From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mozc: init at unstable-2024-02-09, fcitx5-mozc: 2.26.4220.102 -> unstable-2024-02-09
Date: Mon, 20 May 2024 10:10:30 +0000
Message-ID: <251706.c2120127003@nixpkgs.nixlore.dev>
In-Reply-To: <251706@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706#issuecomment-2120127003
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@musjj thanks for the thoughtful reply; now that https://github.com/NixOS/nixpkgs/pull/296035 is closed I've changed my mind somewhat.

> Which should solve the problem I think.

Yes, I took another look at the [code](https://github.com/utuhiro78/merge-ut-dictionaries/blob/d44c83d4bfd947fb4369e6b0c2e6111e2f9bfaba/src/remove_duplicate_ut_entries.rb) and it ignores the mozc id of the individual dictionaries. I thought that one would have to change the mozc id of each individual dictionary, but this is not the case. Sorry for the confusion.

> As for the jawiki thing, yeah you're right thanks for pointing it out. I'll probably make a repo to track it, just like I did with [`jp-zip-codes`](https://github.com/musjj/jp-zip-codes).

Yes, I agree that mirroring is the ideal solution.

As suggested in https://github.com/NixOS/nixpkgs/pull/296035#issuecomment-1998924322 I think it is cleaner to split the dictionary into a separate derivation (e.g. [mozcdic-ut](https://github.com/stephen-huan/nixos-config/blob/master/pkgs/tools/inputmethods/mozcdic-ut/default.nix)). This would allow the dictionary (which has some substantial logic) to be shared between fcitx5 and ibus, as opposed to sharing a mozc derivation, which there seems to be some pushback against. It also keeps the dictionary conceptually separate from the mozc build, which makes the derivation easier to understand and maintain in my opinion.

> As for the ibus stuff, I'm not really sure since I never used it. But theoretically it should be possible to share the mozc package between it, by making the right overrides to the `bazelTargets`.

If this PR lands I might open a PR to ibus-engines.mozc to share the mozc derivation, but they might be opposed for similar reasons as here. I think splitting the dictionary is a good compromise position that shares the most work between fcitx5 and ibus while keeping the implementations uncoupled.
