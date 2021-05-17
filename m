From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clementine: fetchpatch to fix execution on wayland; some cleanup
Date: Mon, 17 May 2021 16:41:43 +0000
Message-ID: <121493.c842472409@nixpkgs.nixlore.dev>
In-Reply-To: <121493@nixpkgs.nixlore.dev>
References: <121493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121493#issuecomment-842472409
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This would move our clementine version from "release candidate" to "nightly" territory.

fair point, i hadn't considered this as a significant change

their RC1 is from 2020-01-02 and they've had 604 commits since then, it doesn't seem unreasonable to take a CI/CD pre-release at this point...
(though bumping this PR to the latest before it is merged seems like a good idea to me)

the segfault occurs in `XKeysymToKeycode` from `libX11.so.6`, and appears to be specific to wayland

there is an upstream issue open for this
https://github.com/clementine-player/Clementine/issues/6587
whence there is a "short-term fix" whose change appears to still be in the master branch, via `2179027a6d97530c857e43be873baacd696ff332`
i suppose we could fetchpatch that one, but that feels like leaving 603 improvements on the table to me

this PR was only ever intended to be a courtesy side-effect of my trying out of the app, i wasn't expecting complications (though you raise a valid point) and would have hoped the maintainer would take it from there...
