From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: strictDeps breaks libs in checkInputs
Date: Mon, 07 Mar 2022 21:48:28 +0000
Message-ID: <161570.c1061170795@nixpkgs.nixlore.dev>
In-Reply-To: <161570@nixpkgs.nixlore.dev>
References: <161570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161570#issuecomment-1061170795
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you afraid that checkInputs might run setupHooks ?
Honestly I think that's a feature: you need them for a lot of things, for example to be able to compile ocaml code...

Plus the mental model "checkInputs are inputs added when doCheck is true" should be kept simple. The fact that it is added to both native and non native buildinputs comes from the fact that we never cross compile tests, so nativeCheckInputs makes no sense.
