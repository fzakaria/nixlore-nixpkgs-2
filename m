From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Empty list leads to non-existent CapabilityBoundingSet
Date: Tue, 08 Feb 2022 12:14:04 +0000
Message-ID: <120617.c1032543216@nixpkgs.nixlore.dev>
In-Reply-To: <120617@nixpkgs.nixlore.dev>
References: <120617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120617#issuecomment-1032543216
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems fixable by turning the unit options from `attrsOf x` into a submodule with `freeformType = attrsOf x`, so that this option can have a better type that conforms to the expectations expressed in this issue.

This is not the only problem that can be solved with `freeformType`. https://github.com/NixOS/nixpkgs/issues/158606
