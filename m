From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.apple_sdk_11_0: add Security dependency on xpc
Date: Wed, 11 Jan 2023 19:08:28 +0000
Message-ID: <207123.c1379357472@nixpkgs.nixlore.dev>
In-Reply-To: <207123@nixpkgs.nixlore.dev>
References: <207123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207123#issuecomment-1379357472
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tbh, workflow is a little bit of a mystery to me too. 🙂

Hydra doesn't build staging, so testing is manual and something you have to arrange for yourself, I believe? We recently had a community M1 Mac Mini set up which I've been using for large testing builds. You can ask Winter in [#macos:nixos.org](https://matrix.to/#/#macos:nixos.org) for access to that, I think yay or nay is reputation-based. (I believe there are also Linux community boxes, but don't use them or know who manages those.)

Staging-next *is* tested by Hydra. There is always a PR open for staging-next while it's active, and you'll likely be pinged for issues related to your change, but it's also recommended you try monitor these builds yourself. I'm not sure how averse we are to reverting changes. (Ie. if it's okay to land small changes on staging without manual testing, then see how they fare on Hydra in staging-next and revert if necessary.)

As for this PR, I think it looks good on the surface. Security does have a dependency on XPC, so this makes sense. You can verify this with something like:
```sh
swiftc -scan-dependencies - <<< "import Security"
```
This spits out a structure with a `modules` list. The entries of this are pairs, where the first is an identifier (`{ clang: "foo" }` or `{ swift: "foo"}` to distinguish Clang / Swift modules.) and the second metadata. Security is a Clang module only (no Swift overload), and has XPC listed in `directDependencies`.
