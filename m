From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud26: init at 26.0.0beta1
Date: Mon, 30 Jan 2023 04:18:39 +0000
Message-ID: <212912.c1407972979@nixpkgs.nixlore.dev>
In-Reply-To: <212912@nixpkgs.nixlore.dev>
References: <212912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212912#issuecomment-1407972979
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can also do that with overlays very easily. If not we should adjust the packaging of nextcloud.

yeah, doing this via an overlay is near impossible via the `let` usage of the `generic` function. are you recommending passing the current `generic` function through some symbol like `pkgs.nextcloud.mkDerivation`?

> That statement is wrong.` unstable-XXXX-XX-XX` is used if there are no release tags or the latest release is years in the past and we would need to cherry-pick 10s of patches to make it work.

considering how we package nextcloud, that is how I read the `nextcloud26` symbol, it is a derivation with "no release tags", and since we had others in nixpkgs, it seems fine; then once they cut the first tag, we can move over.

> Also backporting this to 22.11 is wrong. I am going to revert that in https://github.com/NixOS/nixpkgs/pull/213226

as such, I am mixed on this being "wrong", but I can see that there is not much benefit to the backport, and my actions there reflected my own interest and the perceived eagerness of the community via the actions of a core maintainer.

---

> Nextcloud does not allow to easily downgrade your database in case there are problems and it is not worth the extra effort.

that said, I would ask how much we concerned with people accidentally upgrading? I get that downgrades are impossible, but that this is a problem with loads more software than nextcloud. e.g. signal. also, there are a lot of things that even jumping between stable releases can break, and as you call out it is impossible to go back. as such, my upgrade process usually involves a pile of backups, and a well laid plan; I get that everybody may not, but there is only so much we can do?

if this change would serve to make nixos and nixpkgs worse by breaking lots of installations, could merge the package with a broken or unsupported platform flag? this is kind of a misuse of those flags, so maybe the right move is to advocate for the idea of a "beta/prerelease/unstable" flag in derivation metadata?
