From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] top-level, lib: Remove platform attribute of platforms
Date: Tue, 02 Feb 2021 10:45:18 +0000
Message-ID: <110544.c771545568@nixpkgs.nixlore.dev>
In-Reply-To: <110544@nixpkgs.nixlore.dev>
References: <110544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110544#issuecomment-771545568
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Were those values intended to be entirely internal to Nixpkgs?

Should a compatibility shim be put in place to prevent external breakage?

Right now, I'm in a situation where I cannot just push the fix to Mobile NixOS because there are other breakage with cross-compilation that needs to be addressed. Applying the patch means I need an out-of-tree workaround to work with a known-good Nixpkgs. Not applying it means Hydra can't show the progress with regards to regressions.

As a broader topic, not really fit for here, what's the expected stability of Nixpkgs APIs? Should things just disappear like that? Should there always be a transition period where both are possible?

Sorry, I don't want to only rant here. I know the change is entirely made with good intentions in mind, and with Nixpkgs in mind.

I want to get the ball rolling about thinking how to make all the platform things less problematic to use external to Nixpkgs. I think there were other changes with 20.09->21.05, that'll bite a few individuals who stick to stable I'm sure.

These kind of breakage also make bisecting across different repos a bit more cumbersome.
