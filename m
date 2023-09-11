From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swraid/mdcheck: add mdcheck timer for swraid device scrub
Date: Mon, 11 Sep 2023 05:19:14 +0000
Message-ID: <204713.c1713182116@nixpkgs.nixlore.dev>
In-Reply-To: <204713@nixpkgs.nixlore.dev>
References: <204713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204713#issuecomment-1713182116
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been sitting here for a while and I just recently was in the weeds with #123466 and #254429.

After reviewing the upstream units carefully I strongly vote against getting rid of them. The upstream udev rules and systemd units are intricately intertwined and rebuilding them on the NixOS side will quickly turn into an unsustainable hot mess. Looking at the unreleased changes upstream.

If the check timer really doesn't activate (I didn't check that, I only worked to fix the monitor service in those previous PRs), then I'm all for using the drop-in unit approach and keeping the changeset as minimal as possible but would strongly recommend to extend the test. I've broken master yesterday which warranted a further extension of the tests and as this is storage, we need to be careful not having to say "sorry" to our users by screwing up currently working systems.
