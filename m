From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature request: fetchZip: repack option to recompress the output
Date: Tue, 13 Feb 2024 16:40:19 +0000
Message-ID: <255657.c1941974723@nixpkgs.nixlore.dev>
In-Reply-To: <255657@nixpkgs.nixlore.dev>
References: <255657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255657#issuecomment-1941974723
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've got a usable implementation at https://github.com/NixOS/nixpkgs/commit/3cf1fb660255fce314a550fc926d487a2dafed74
this lacks automatic setting of `name`, which when not adjusted results in `mkDerivation` failing to unpack the supplied source because it does not have the appropriate filename extension
(is this desired behaviour?)

this currently requires the user to manually set `name` at the place it's used, as here: https://github.com/evils/nixpkgs/commit/cc863366f6c935d2386a0b94dde7e760a9cf600b#diff-573832f7b46b69b2e997920b63f29adf9418a641ec3308589988b58d41d3b2bbR102
but considering this is not a feature we seem to want to encourage, maybe this is a desirable barrier?

i'm also not seeing a quick way to drop this in instead of the `recompressTarball` in `chromium`
and it does not seem to work for `fetchFromGitHub` in `clickhouse`, which also recompresses its output, but requires fetching via Git
