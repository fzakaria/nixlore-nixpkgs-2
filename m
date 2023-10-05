From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Thu, 05 Oct 2023 22:20:31 +0000
Message-ID: <259039.c1749735129@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1749735129
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * All indications so far are that the only known exploit for this vulnerability does not impact NixOS or Nix built binaries, since we build roughly everything with an rpath (which Qualys has said they haven't found a way to make their exploit work against, since it relies on overwriting the default rpath value).
>   * It's speculation, but not ungrounded, and I've yet to see evidence against it.
>   * If there's another way to exploit this, by the time it gets found the patch will likely have made it to channels.

That's a fair point, and makes me feel much more neutral about waiting out the glibc staging-23.05 build without a backport.

> This PR has not seen a lot of testing, it does things that are unusual (`pkgsStatic` usage - I don't think we have much precedent for this in the "base system"?) and that I could imagine to break in some weird configurations like cross builds, tier 3+ platforms, etc.

As mentioned upthread, we ship `pkgsStatic.busybox-sandbox-shell` as a dependency of `pkgs.nix` on all Linux systems except RISC-V (where it uses `pkgs.busybox`), so that particular part has seen plenty of testing.
