From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: 11.2.3 -> 11.3.4
Date: Fri, 10 Feb 2023 17:58:23 +0000
Message-ID: <214425.c1426150821@nixpkgs.nixlore.dev>
In-Reply-To: <214425@nixpkgs.nixlore.dev>
References: <214425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214425#issuecomment-1426150821
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have identified the issue. When building on Darwin, the `$PWD` inside the builder is e.g.: `/private/tmp/nix-build-teleport-webassets-11.3.2.drv-1/source`

In the Teleport webpack config, there is a line that excludes any file whose full path contains `assets` or `node_modules`. Not even a single component of the path (e.g. an exact match), but anything that contains that string.

https://github.com/gravitational/teleport/blob/b1a29ce99a00e1a4d41989d0abdbad5f97fb31c1/web/packages/build/webpack/webpack.base.js#L104

This means that even if a parent (grandparent, etc.) dir is named  "assets", "webassets", "assets-for-build" etc., these files are skipped over in the config.

I'll see if I can get the fix upstream, and if so, will update this PR when the fix is in the v11 branch. Otherwise, we can simply rename the `webassets` derivation, but that can potentially be a ticking timebomb until someone renames it again :sweat_smile: .
