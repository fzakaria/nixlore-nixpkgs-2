From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network_cmds: unconditionally exclude Unbound
Date: Mon, 03 Apr 2023 12:04:34 +0000
Message-ID: <224423.c1494198570@nixpkgs.nixlore.dev>
In-Reply-To: <224423@nixpkgs.nixlore.dev>
References: <224423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224423#issuecomment-1494198570
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the SDK bump I [patched it to depend on current OpenSSL 1.x](https://github.com/toonn/nixpkgs/commit/a14053a701344), I could bring those patches up to date probably but if nothing depends on it anyway, I'm in favor of dropping it.

Thanks for your work on those patches. I also agree.

I checked the version shipped in `network_cmds`, and it’s very old (1.5.1). There’s at least one [known vulnerability][cves] if not more. It we wanted to continue shipping an `unbound` binary in `darwin.network_cmds`, it would make more sense to symlink the binary from the maintained version in nixpkgs than to continue to build this old one. However, anything that does need Unbound should really just take the dependency directly (since it’ll have to do that for other platforms anyway).

[cves]: https://cve.mitre.org/cgi-bin/cvekey.cgi?keyword=unbound
