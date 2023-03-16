From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: lib/flake
Date: Thu, 16 Mar 2023 07:46:54 +0000
Message-ID: <119967.c1471464342@nixpkgs.nixlore.dev>
In-Reply-To: <119967@nixpkgs.nixlore.dev>
References: <119967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119967#issuecomment-1471464342
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this actually have a benefit over using the nixpkgs flake though? Because as far as I know it's not possible to only fetch a subdirectory from github. So you'll always have to fetch the full nixpkgs source anyways.

Is an additional advantage that you can use this without specifying a `${system}`, so you can use this in system-agnostic parts of the flake output? Sometimes I get caught in an awkward dependency tree when trying to get a `pkgs` reference in a flake through `nixpkgs.legacyPackages.${system}` if I don't have a system yet.

Or is there a better way to achieve that?
