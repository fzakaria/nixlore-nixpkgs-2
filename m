From: "jonathanlking" <jonathanlking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: p11-kit fails to build locally on non-NixOS systems (single-user install) due to failing tests on master
Date: Mon, 01 Jan 2024 16:26:13 +0000
Message-ID: <96715.c1873390035@nixpkgs.nixlore.dev>
In-Reply-To: <96715@nixpkgs.nixlore.dev>
References: <96715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96715#issuecomment-1873390035
X-GitHub-Login: jonathanlking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The two problematic tests are `test-rpc` and `test-conf`.
I looked to see if there was a way to configure this through meson, and therefore the nix `mesonCheckFlags`, but there doesn't appear to be one _yet_ (see https://github.com/mesonbuild/meson/issues/6999 and https://github.com/mesonbuild/meson/pull/11502).

I think the next option is to patch the `meson.build` file to remove these tests.
@vcunat does that sound reasonable? (If so, I'll try that out and open a PR 🙂)
