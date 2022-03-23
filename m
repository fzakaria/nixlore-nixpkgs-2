From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-rebuild: log output to systemd journal
Date: Wed, 23 Mar 2022 12:00:42 +0000
Message-ID: <147272.c1076295088@nixpkgs.nixlore.dev>
In-Reply-To: <147272@nixpkgs.nixlore.dev>
References: <147272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147272#issuecomment-1076295088
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch mostly to avoid logging the build log, which is excessive duplication and not something that can be relied on either, as logs of cached builds won't be duplicated into the system log anyway.

Perhaps a good option is make the script to wrap itself (or redirect its output with `exec`) after the `nix-build`s are done and mutation starts.
