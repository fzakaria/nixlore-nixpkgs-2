From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doc: base installed tools should not be wrapped
Date: Wed, 11 Jan 2023 13:17:15 +0000
Message-ID: <209374.c1378738903@nixpkgs.nixlore.dev>
In-Reply-To: <209374@nixpkgs.nixlore.dev>
References: <209374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209374#issuecomment-1378738903
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't agree. There are a number of situations where programs are run in nearly empty paths (notably systemd units), so wrapping even basic tools is useful. Besides, makeWrapper now dedupes entries, iirc.

systemd units have a default of coreutils, findutils, gnugrep, gnused, systemd for bin and sbin. Wrapping those tools is not required.

> as a meta point, maintainers have the option to also replace bare program names with /nix/store paths, as is done for shared objects; generally this is a lot of work, and wrapping is just easier

That is not generally correct. For example for libraries it is general way easier to hardcode the store path to avoid having to wrap every program that links against the program.

> Instead of wrapping by adding each individual item to PATH, how about building an environment using `symlinkJoin` or similar and than add that instead? That's what I've been doing in general to avoid exactly the issue of PATH length limitations.

Thats a really good idea. We should be able to migrate almost all makeBinPath to that.

---

You're code example has several problems which make it harder to work with NixOS. If we formalize this, it is the perfect time to do it right.

- They ignore users PATH priority and tool choice. If I have another compatible implementation in my PATH already or use a wrapper then they are overwritten. If there is no need to overlay a binary such fallback paths should be always suffixed. We had this problem with xdg-utils already and suffix is in most cases the correct choice. 
- it makes delivering security updates for programs harder because they will trigger more rebuilds for more packages. See the recent openssh removal from rustPlatforms inner workings.
- it will make using overlays harder because they would cause more rebuilds which are not justified.
	- maybe we can implement this in a way to avoid rebuilding packages completely.
	- Maybe saving phases to the nix store could help but that's in the work for a long time and will probably not ready in the next months.
- there might be infinite recursions
- not every program works with wrapping and we are not there yet that the wrappers are completely hidden. Also we want to migrate to binary wrappers by default before starting with this.

How about we expose the default path in top-level as some core package and advice people to install that on anything that is not a recent linux with gnu tools?
