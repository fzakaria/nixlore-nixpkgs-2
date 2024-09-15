From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: remove overuses of `with lib;`
Date: Sun, 15 Sep 2024 16:24:17 +0000
Message-ID: <208242.c2351664086@nixpkgs.nixlore.dev>
In-Reply-To: <208242@nixpkgs.nixlore.dev>
References: <208242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208242#issuecomment-2351664086
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any performance benefit from this?

I don't really like this change, you're basically asking people to explicitly either enumerate all the functions they use from a set or always add `lib.` to it. I agree that it is harder for someone who is not involved or just starting out to figure out the ancestry, but this should be a maintainer's decision, rather than an enforcement?

The only way this probably should be enforced if you had something like Go which "auto-imports" the module you use so it is transparent to the editor if there are no performance implications.

It's easy to do after writing the module, but when initially writing the library it's just a pain in the ass without `with lib;` and becomes annoying rather quickly.

Unrelated to the `with lib;` but the documentation changes have also been rather been annoying, if I recall correctly the enforcement of `lib.mdDoc` broke all my local modules back when it was introduced and now it's going away which also decided to spam a bunch of warnings, to the point I don't even write descriptions for custom modules anymore, or do it in comments.
