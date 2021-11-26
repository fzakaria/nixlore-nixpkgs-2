From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv/generic: Fix generic builder lints
Date: Fri, 26 Nov 2021 02:33:03 +0000
Message-ID: <147448.rc757194311@nixpkgs.nixlore.dev>
In-Reply-To: <147448.rc757187819@nixpkgs.nixlore.dev>
References: <147448@nixpkgs.nixlore.dev> <147448.rc757187819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147448#discussion_r757194311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/builder.sh b/pkgs/stdenv/generic/builder.sh
> @@ -1,10 +1,12 @@
> +set -o errexit -o noclobber -o nounset

> Yes, repeated > foos would fail.

You mean by repeated when I redirect twice to foo or also when I redirect to foo and that file was already in the source tarball?

> why reuse the same file during a single build?

Sure it is not ideal but bug hunting packages that do that and then solve the issue is also not ideal. I think we have way bigger code smells in the shell scripts which cause way more bugs. One that come in mind is that quoting of the most args like options in mkDerivation does not matter to much.

> I guess we'll see if that happens.

The main problem here is that we would need to rebuild (almost) every package to make sure that nothing major breaks and then researching if it was this change or another one on staging is probably not fund and takes a while.

> Also, set -eou pipefail is not actually what you want, it's set -euo pipefail, so it's easier to get wrong 😉 .

I had that discussion before. It does not matter. Both works.

You can try that for example like so:
```ShellSession
$ (set -oeu pipefai)
bash: set: pipefai: invalid option name
```
