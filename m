From: "equill" <equill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sbcl: Small fixes around the phase definitions
Date: Sat, 20 Feb 2021 09:45:10 +0000
Message-ID: <113390.c782596657@nixpkgs.nixlore.dev>
In-Reply-To: <113390@nixpkgs.nixlore.dev>
References: <113390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113390#issuecomment-782596657
X-GitHub-Login: equill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused by the issue with substituting 'mmacosx-version-min=10.4' - that string doesn't exist in that file, so the substitution failure is valid. It hasn't existed in that file at least since 2.0.8, though it's present in the x86 (non-64) and ppc variants of this file.
What confuses me is why it's turned up as a warning now, when it didn't (and I assume should have) previously. I'm guessing it's because the Nixos build system only just acquired this feature.
I'll remove that substitution as another historical artifact, unless anybody points out what I missed.

Now double-checking the gcc/cc issue, which I suspect to be the same thing, and then I'll see if I can figure out what broke `fricas`.
