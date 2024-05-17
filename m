From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: add basic provisioning
Date: Fri, 17 May 2024 10:23:07 +0000
Message-ID: <251598.c2117246591@nixpkgs.nixlore.dev>
In-Reply-To: <251598@nixpkgs.nixlore.dev>
References: <251598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251598#issuecomment-2117246591
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are the lib changes necessary? They add a lot of churn to this PR just shifting things around.

That's just how I usually structure modules when they use a lot of lib, of course it's not necessary :)
I can revert back to `lib.*` everywhere if that makes it easier to digest.

Another thing: I'm not quite sure yet on how to handle is the update process for kanidm after this change. I would like this PR to not block the regular updating process for the unpatched kanidm in any way. But the patches are currently living in nixpkgs and the nixos tests will test both the unpatched and the patched variant.

If a future update to kanidm comes along, the tests cannot succeed until the patches are updated. Does anyone have an idea on how we can decouple the tests into kanidm tests and "patched" kanidm tests that can run independently?
