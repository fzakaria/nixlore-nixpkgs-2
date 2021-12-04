From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcsclite ships a systemd service unit with an unreplaced ${prefix} variable
Date: Sat, 04 Dec 2021 02:10:47 +0000
Message-ID: <148538.c985948237@nixpkgs.nixlore.dev>
In-Reply-To: <148538@nixpkgs.nixlore.dev>
References: <148538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148538#issuecomment-985948237
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I am not particularly good with Autotools, but it seems to me that it is an upstream bug. The generate `./configure` does this replacement, but I think it is supposed to happen only in a context in which this `${prefix}` will be further expanded, not in plaintext files intended to be simply copied to their final install location.
