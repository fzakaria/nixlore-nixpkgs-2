From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio: Add pyzmq as dependency to gr-zeromq
Date: Mon, 07 Feb 2022 17:06:05 +0000
Message-ID: <158070.c1031703236@nixpkgs.nixlore.dev>
In-Reply-To: <158070@nixpkgs.nixlore.dev>
References: <158070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158070#issuecomment-1031703236
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@charles-dyfis-net sorry for not being responsive, it's an exam period for me nowadays. It might be nice to open an issue upstream just to ask them if they would consider this dependency a mandatory one, and perhaps point them towards the difference between Fedora and Debian, they are rather responsive there from my experience.

I'd like to stick to their preference regarding this, and I'd also like their cmake files to check for the existence of this dependency for the `gr-zeromq` module. If `pyzmq` is considered optional by upstream for this module, remember you can always use the `gnuradio` wrapper derivation available in Nixpkgs which was created back in #99685 just for this kind of scenarios - you can use the `extraPythonPackages` when you `override` the `gnuradio` package and that will not cause a rebuild of the whole package, but just the wrapper.
