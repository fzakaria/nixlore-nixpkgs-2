From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildBazelPackage: optionally run bazel tests in checkPhase
Date: Wed, 05 Apr 2023 10:56:15 +0000
Message-ID: <192639.c1497294606@nixpkgs.nixlore.dev>
In-Reply-To: <192639@nixpkgs.nixlore.dev>
References: <192639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192639#issuecomment-1497294606
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's a bit strange that the tests are done in the build phase. I see the comment explaining why here: https://github.com/NixOS/nixpkgs/pull/192639#issuecomment-1256516323, but I think it would be cleaner to have the tests be run in a completely separate derivation to prevent pollution between the two outputs, maybe as `passthru.tests` rather than the check phase.
