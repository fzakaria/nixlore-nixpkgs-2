From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: add schemes "with docs"
Date: Mon, 07 Aug 2023 15:56:03 +0000
Message-ID: <247364.r1565677394@nixpkgs.nixlore.dev>
In-Reply-To: <247364@nixpkgs.nixlore.dev>
References: <247364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247364#pullrequestreview-1565677394
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We definitely need something like this to resolve binary cache problem for the doc-containers, but I'm not really a huge fan of this approach of adding more pre-combined environments.

I'd prefer including the docs by default and making the interface for removing them less clunky (maybe something like `texlive.combined.scheme-medium.override { withDocs = false; }`, similar to most other derivations in nixpkgs). But this should probably wait until combining becomes essentially free with the format containers.
