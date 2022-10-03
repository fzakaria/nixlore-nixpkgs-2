From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnx: add Python support to runtime, package onnx-related Python packages
Date: Mon, 03 Oct 2022 10:50:19 +0000
Message-ID: <193188.c1265264255@nixpkgs.nixlore.dev>
In-Reply-To: <193188@nixpkgs.nixlore.dev>
References: <193188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193188#issuecomment-1265264255
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding Python support this way is not a good way. Here a wheel is created (which is fine) and installed in a `python` output. The `propagated-build-inputs` file is put in the `dev` output. That's fine, except that `stdenv.mkDerivation` does not automatically add `dev` when `python` is included, whereas it does in case of `out`. This means that when you want to use these bindings in another Python package, pip will complain it cannot find it.
