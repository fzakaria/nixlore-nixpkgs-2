From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytest-check-hook: Split disabledTestFiles on whitespace
Date: Sun, 14 Feb 2021 20:58:50 +0000
Message-ID: <113153.c778840850@nixpkgs.nixlore.dev>
In-Reply-To: <113153@nixpkgs.nixlore.dev>
References: <113153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113153#issuecomment-778840850
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's fair.

It seems like there are other flags like pytestFlagsArray that do work and are able to be passed with multiple elements in the array, and yet this one will currently not work if passed from nix with multiple elements in the array -- i.e. it can only be used as `disabledTestFile` (no plural) if you're setting the array in nix. I'm not sure how those other flags are able to solve this problem.

I don't really want this PR to get merged, but just filed it to start the conversation about how to use disabledTestFiles if you need to disable multiple files. Should we recommend setting it inside preCheck in the documentation, rather than setting it in nix code?
