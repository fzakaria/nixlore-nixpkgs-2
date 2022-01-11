From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] staging-next: 21.11 iteration 5 - 2022-01-11
Date: Tue, 11 Jan 2022 10:38:22 +0000
Message-ID: <154489.c1009832048@nixpkgs.nixlore.dev>
In-Reply-To: <154489@nixpkgs.nixlore.dev>
References: <154489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154489#issuecomment-1009832048
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm pretty sure I am to blame for this and will look into it.

Turns out I am innocent in this case! In any case fix for `master` at: #154506, for staging-next-21.11 at #154507.

The issue was that darwin specific stuff was conditional on `x86_64-darwin` only, so eval broke when only `aarch64-darwin`, but not `x86_64-darwin` was in `supportedSystems`, so it'll also be fixed with the next eval directly.
