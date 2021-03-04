From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: fix build on Darwin
Date: Thu, 04 Mar 2021 15:24:58 +0000
Message-ID: <115083.c790697986@nixpkgs.nixlore.dev>
In-Reply-To: <115083@nixpkgs.nixlore.dev>
References: <115083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115083#issuecomment-790697986
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> forceSystem

This also amounts to a new invocation of Nixpkgs, but with a bad name. It also doesn't preserve `config` and `overlays`. It also hides the fact that it's not memoized. If you invoke it multiple times, it's just as expensive as invoking Nixpkgs multiple times. What's worse, the ease of use will cause people to duplicate the call instead of using a let binding that would 'memoize' it.
