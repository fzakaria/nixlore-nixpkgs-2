From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdesktop (telegram desktop): calls don't work on latest unstable (crash)
Date: Tue, 20 Jul 2021 01:18:13 +0000
Message-ID: <126285.c882971211@nixpkgs.nixlore.dev>
In-Reply-To: <126285@nixpkgs.nixlore.dev>
References: <126285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126285#issuecomment-882971211
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is the backtrace from gdb.

A funny backtrace. Firstly it calls webrtc functions from tg_owt, at the medium of the backtrace it starts to use libtgvoip's webrtc_dsp and then it uses destructors from tg_owt, again.

I don't think two copies of the same library of different versions could really co-exist in one address namespace. Maintainer should allow tdesktop to use bundled libtgvoip that links to tg_owt.
