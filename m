From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl-modules: set PERL_HASH_SEED=0
Date: Mon, 11 Oct 2021 06:33:30 +0000
Message-ID: <141083.c939724937@nixpkgs.nixlore.dev>
In-Reply-To: <141083@nixpkgs.nixlore.dev>
References: <141083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141083#issuecomment-939724937
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stigtsp @trofi yeah, I'm more inclined to have this be in a build/check on modules that need it rather than site-wide.  Quoting `perlsec`, emphasis mine:

>Without compiling a special Perl, there is no way to get the exact same behavior of any versions prior to Perl 5.18.0. The closest one can get is by setting PERL_PERTURB_KEYS to 0 and setting the PERL_HASH_SEED to a known value. ***We do not advise those settings for production use*** due to the above security considerations.
