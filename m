From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.19.3 -> 1.20.1
Date: Sat, 03 Oct 2020 12:04:51 +0000
Message-ID: <98476.c703092969@nixpkgs.nixlore.dev>
In-Reply-To: <98476@nixpkgs.nixlore.dev>
References: <98476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98476#issuecomment-703092969
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The user directory background process, crashes, and immediately retries, not processing any updates, of course immediately crashing again. repeat multiple times per second. When the user directory crashes that means _new_ users the server sees won't be processed, which means the user directory won't show them to you when you search for their usernames when you want to invite them or otherwise.

@Ekleog in the past 24 hours my synapse has logged 10 027 118 lines.  And that is with a log level changed up from nixos default INFO to WARN. With this specific traceback occuring 2-4 times _per second_ at the error log level.

Which is two orders of magnitude worse.

I have a suspicion that this bug is also what's causing my synapse to idle at 70% CPU.

As for where this is described in the issue I linked:

>User directory gets stuck

>The main issue is that the error path seems to continue throwing errors and stops making progress.
