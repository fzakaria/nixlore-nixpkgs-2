From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] collection: format, fix cross-compile, cleanups, etc.
Date: Fri, 19 Mar 2021 14:11:32 +0000
Message-ID: <115197.c802862082@nixpkgs.nixlore.dev>
In-Reply-To: <115197@nixpkgs.nixlore.dev>
References: <115197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115197#issuecomment-802862082
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR introduced breaking changes to the public interface of nixpkgs mixed in with trivial formatting changes and cleanups and was merged within little over 24h after all but one review (which was done before the breakage was introduced).

I can sympathize with the desire to bring the attribute names in `pythonPackages` in line with the upstream names and PyPi, but downstream users depend on these attributes and removing them introduces unnecessary and unmanaged breakage (for example [this is how I got wind of this PR](https://code.tvl.fyi/commit/third_party/lieer/default.nix?id=90fdd7f23d6cc0d1374332d49218aef9a0d6a52f)). Maybe the renames should have waited until we have [alias support for pythonPackages](https://github.com/NixOS/nixpkgs/pull/116367)?
