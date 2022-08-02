From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Tue, 02 Aug 2022 01:21:17 +0000
Message-ID: <177578.r1058002697@nixpkgs.nixlore.dev>
In-Reply-To: <177578@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#pullrequestreview-1058002697
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are very much abusing the new recursive overrides with passthru here. This is not how passthru is supposed to be used and not why the new overrides where introduced. This will cause confusion in the future and potentially block changes in passthru. Passthru is supposed to allow adding extra variables to the final package like custom versions of packages or to reference extra tests or an updated script. Overwriting passthru should not change the package itself but only consumer. Right now passthru could be changed to be immutable and I don't think anything would break. After this PR this is would no longer the case.

The right approach here is to build a wrapper around callPackage or a generic.nix, so that only changes in inputs affect the package and not a change from the backdoor propagates up. I am also not sure how this will affect overlays and what unintended outcomes this could have.
