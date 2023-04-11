From: "olivia-fl" <olivia-fl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] promexplorer: init at 0.0.3
Date: Tue, 11 Apr 2023 17:20:58 +0000
Message-ID: <224854.c1503804833@nixpkgs.nixlore.dev>
In-Reply-To: <224854@nixpkgs.nixlore.dev>
References: <224854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224854#issuecomment-1503804833
X-GitHub-Login: olivia-fl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `Security` dependency comes from nim's standard library rng, and so any nim app that uses the rng currently needs it explicitly declared. Because of this, most nim apps in nixpkgs are currently broken on darwin.

It seems like how this would work ideally is that the nim standard library should have `propagatedBuildInputs = optional isDarwin Security`, but I haven't figured out a good way to do this, because the standard library is bundled with the `nim` derivation. `nim` is always a `nativeBuildInput`, and so it's propagated inputs don't get passed through.
