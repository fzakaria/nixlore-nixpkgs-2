From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger-live-desktop: fix missing gschema settings
Date: Sun, 12 Dec 2021 12:25:11 +0000
Message-ID: <106711.r829620585@nixpkgs.nixlore.dev>
In-Reply-To: <106711@nixpkgs.nixlore.dev>
References: <106711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106711#pullrequestreview-829620585
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry, I only actually looked at the patch now. I'm not sure how this is supposed to be working, you have just defined a variable `extraPkgs` which isn't used anywhere. I think `wrapGAppsHook` cannot be used by the app image builder since it needs to be defined as a native build input. So I suggest you update the PR to instead do the same as [here](https://github.com/NixOS/nixpkgs/pull/104668/files#diff-79504e99066ccb817007c83ef128705bf2aa35fc97dee10e57d3241f61b364a5R25-R28) as suggested by @asymmetric.
