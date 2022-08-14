From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] abseil-cpp: lock in provided vocabulary types
Date: Sun, 14 Aug 2022 21:52:44 +0000
Message-ID: <186490.c1214455404@nixpkgs.nixlore.dev>
In-Reply-To: <186490@nixpkgs.nixlore.dev>
References: <186490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186490#issuecomment-1214455404
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Part of the reason cxxStandard was introduced as an overridable option was to avoid breaking or-tools (https://github.com/NixOS/nixpkgs/pull/143967), and indeed, this PR breaks or-tools.

Apparently `absl::string_view` doesn't implement a conversion operator to `std::string_view`, which would be needed to assign to `std::string`. I pushed a patch for or-tools to fix that failure.

I think we can try to switch over to the `std` provided implementations with 202206 and start phasing out the older LTSs soon.
