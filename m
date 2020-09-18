From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lyrebird: init at 1.1.0
Date: Fri, 18 Sep 2020 10:51:43 +0000
Message-ID: <96895.c694799189@nixpkgs.nixlore.dev>
In-Reply-To: <96895@nixpkgs.nixlore.dev>
References: <96895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96895#issuecomment-694799189
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That does appear to be the problem, as lyrebird tries to load PulseAudio modules via `pacmd load-module`. Having a system-wide PulseAudio server seems to not be compatible with that approach by default, assuming none of the basic design behind this [*13 year old report*](https://narkive.com/RyQTiLPL.6) has been changed.

> Normally the automatic module loading bit will fail with system PAs
> because module loading is not allowed and thus the module-cli-protocol-
> unix cannot be loaded.

> Either way, this is by design and I'm not sure it's something we should
> change, especially as system mode is not really recommended or really
> heavily tested upstream.
