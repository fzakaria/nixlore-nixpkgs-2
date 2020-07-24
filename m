From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git: sysconfdir is "$out/etc" on Darwin, but "/etc" on all other platforms
Date: Fri, 24 Jul 2020 19:19:18 +0000
Message-ID: <93784.c663693579@nixpkgs.nixlore.dev>
In-Reply-To: <93784@nixpkgs.nixlore.dev>
References: <93784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93784#issuecomment-663693579
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My opinion, which I'd like the maintainers to validate or invalidate, is that git's "system" configuration should be owned by the derivation; and so git on all platforms should look in ${prefix}/etc (meaning $out/etc in a nix context) for the "sytem" configuration -- and anything in /etc/gitconfig would be ignored.

IMO looking up `/etc/gitconfig` is better as it enables easy NixOS configuration via `environment.etc` **without** having to rebuild Git (which takes quite some time, especially for the tests - but the rebuild issue could be solved via a wrapper). But I don't think we have any well known formal guidelines for such cases and the behaviour in Nixpkgs is probably a bit inconsistent (though `/etc` is often used AFAIK, sometimes with a fallback to `$out/etc` which might be an option for your case).

> For example, another derivation might fail to build while retrieving dependencies from a private git repository, probably with an "authentication failure" error.

What do you refer to here? I don't think `/etc/gitconfig` is/should be bind mounted from the host into the build sandbox (but I didn't check if that's the case or not). Or do you mean something else?

> This could potentially be a breaking change, though -- there may be folks and packages running on non-Darwin platforms that are using /etc/gitconfig to set behavior.

Yes, that would be a breaking change that we'd need to document in the release notes (I'm e.g. a user of `/etc/gitconfig`).

> Unfortunately, I can't find a way to compile or configure git to look for a system config file in both places (and I'm not sure that would be appropriate given Nix's design principles);

I guess if there's a big enough need for that we could look into patching the source-code, but maintaining Nixpkgs specific patches is obviously never ideal (though we already do this for some packages).

I was hoping the usage of `$out/etc` on Darwin would be due to problems using `/etc` but 641a1e433a20d0748775a3c9fd1c633f141ff279 indeed seems problematic regarding consistency (without a "real" reason).
