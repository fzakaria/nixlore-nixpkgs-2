From: "byrongibson" <byrongibson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos rebuild fails with "No space left on device"
Date: Wed, 13 Oct 2021 11:23:02 +0000
Message-ID: <141417.c942199858@nixpkgs.nixlore.dev>
In-Reply-To: <141417@nixpkgs.nixlore.dev>
References: <141417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141417#issuecomment-942199858
X-GitHub-Login: byrongibson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this problem too, it’s because nixos-rebuild creates a temporary directory `/build` at the beginning of the build, and then destroys it at the end.  But sometimes a package requires more space than /build provides by default, like VirtualBox for instance.

I solved it by scripting `nixos-rebuild` into a [simple bash script](https://github.com/byrongibson/nixos-setup/blob/main/scripts/nixos-rebuild.sh) that does the following:

1. Check the `nixos-rebuild` argument and take a ZFS snapshot if it’s anything other than `dry-build`, `dry-activate`, or `switch —rollback`.  I should probably include `build-vm` in that check too.
2. Check if `/build` already exists and destroy it if so.  If you don’t do this you’ll end up with a ton of nested /build directories after subsequent rebuilds.
3. Create a new /build, and mount a 6GB or more tmpfs partition to it.  Experiment with size until your build works.  For example, iirc VirtualBox required a 10GB /build, and it took several tries with increasing build size to figure that out.  Then I switched to Qemu and removed VB from my builds and this wasn’t required anymore.
4. Call `nixos-rebuild` with whatever switch was passed to the script as an argument - boot, switch, dry-build, etc.
5. Destroy /build on build completion.

PS - in my script I have a number of `sleep 5` just b/c I like to see the script messages before a wall of build info sends them up the buffer, but they’re not necessary to the script in any way.
