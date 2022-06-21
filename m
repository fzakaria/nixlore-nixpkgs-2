From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] koreader: build from source
Date: Tue, 21 Jun 2022 01:15:14 +0000
Message-ID: <178320.c1161032058@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320#issuecomment-1161032058
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My two cents.
You should keep this file, instead of "editing" it.

First and foremost, correcting what you have said before in https://github.com/koreader/koreader-base/issues/1486, using precompiled packages is not frowned upon in Nixpkgs. Indeed it is sometimes a necessity (for closed source programs), or it is sometimes way easier to rely on a precompiled binary instead of a long and intricated process.

Second, that being said, most of the time compiling from sources is slower and more tedious and error-prone than using a precompiled file. Nonetheless, many people prefer a compilation from sources.

So, I believe the best course of action is to create two derivations: one for tracking the precompiled distribution provided by upstream (call it `koreader-bin`), and the other for tracking the human-readable source code.

Third, you are thwarting the _raison d'étre_ here: the process to build from sources is completely different from the process to build from a precompiled. It is like to conflate apples with pears. You do not "patch an apple" in order to produce a pear.
