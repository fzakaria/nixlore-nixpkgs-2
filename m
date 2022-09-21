From: "spagy" <spagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Semgrep crashes on `semgrep scan`
Date: Wed, 21 Sep 2022 13:37:28 +0000
Message-ID: <192149.c1253724546@nixpkgs.nixlore.dev>
In-Reply-To: <192149@nixpkgs.nixlore.dev>
References: <192149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192149#issuecomment-1253724546
X-GitHub-Login: spagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick reply!

It looks like that link is to the `semgrep-core` package. For me that package provides a `semgrep-core` binary, with executable permissions (although 555 not 755 seemingly). That doesn't seem to be the copy of `semgrep-core` that the `semgrep` package uses though.

If just install `semgrep` there's no copy of the `semgrep-core` _package_ on my machine, just a copy of the `semgrep-core` binary with 444 permissions with this path /nix/store/...-semgrep-0.112.1/lib/python3.10/site-packages/semgrep/bin/semgrep-core.

If I install both the `semgrep-core` package and the `semgrep` package, then I have two `semgrep-core` binaries. The one provided by the `semgrep-core` package has 555 permissions, but isn't used by the `semgrep` python script.

Let me know if there's any more info I could provide to help.
