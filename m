From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Thu, 05 Oct 2023 22:02:15 +0000
Message-ID: <259039.c1749714155@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1749714155
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think folks are (understandably) feeling a sense of urgency, given the security situation.

My personal reasoning is:
- The "proper" fix is the glibc patch, which is already merged in staging-23.05.
- This PR has not seen a lot of testing, it does things that are unusual (`pkgsStatic` usage - I don't think we have much precedent for this in the "base system"?) and that I could imagine to break in some weird configurations like cross builds, tier 3+ platforms, etc.
- All indications so far are that the only known exploit for this vulnerability does not impact NixOS or Nix built binaries, since we build roughly everything with an rpath (which Qualys has said they haven't found a way to make their exploit work against, since it relies on overwriting the default rpath value).
  - It's speculation, but not ungrounded, and I've yet to see evidence against it.
  - If there's another way to exploit this, by the time it gets found the patch will likely have made it to channels.

But I'm not going to block this if people feel like it should be backported. To be completely fair, I don't use 23.05, and I'm not going to be the one fixing breakages :-)
