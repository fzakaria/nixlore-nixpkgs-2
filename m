From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: document why we always propagate python
Date: Mon, 27 Jun 2022 18:55:53 +0000
Message-ID: <179318.c1167756530@nixpkgs.nixlore.dev>
In-Reply-To: <179318@nixpkgs.nixlore.dev>
References: <179318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179318#issuecomment-1167756530
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that few extra rebuilds is such a big issue here. What's probably is a real issue is that those rebuilds might require the applications to stop providing the python modules and *vice versa*. Otherwise we may get double references if both the pythonPackage and its tooling are pulled in by a derivation.
