From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netbsd.compat cannot be cross-compiled
Date: Tue, 31 Aug 2021 16:29:49 +0000
Message-ID: <135332.c909393421@nixpkgs.nixlore.dev>
In-Reply-To: <135332@nixpkgs.nixlore.dev>
References: <135332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135332#issuecomment-909393421
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is really tricky, because the Makefile supports cross-compilation, but assumes that you'll always want libnbcompat for the build system (host system in NetBSD terminology), because it's intended to be used for building other build tools that don't get installed.

Convincing it to build for the host system instead is not going to be easy.
