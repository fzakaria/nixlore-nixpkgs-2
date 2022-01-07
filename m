From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: explicitly opt-out GPL-licensed libraries/plugins
Date: Fri, 07 Jan 2022 10:47:08 +0000
Message-ID: <153787.c1007312051@nixpkgs.nixlore.dev>
In-Reply-To: <153787@nixpkgs.nixlore.dev>
References: <153787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153787#issuecomment-1007312051
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One is expected to use `overrideAttrs` to tailor `root` to their specific needs.

That makes sense. Simply remove GSL from the buildInputs shourd be a better choice. The reverse dependency left would only be the Python-GSL interface after `openblas` is available for TMVA.

By the way, FFTW has been disabled from the cmakeFlags before this PR for some reason. Should we drop the limitation?
