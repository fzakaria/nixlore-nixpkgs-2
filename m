From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.Dotenv: init at 0.002
Date: Thu, 09 Jul 2020 09:53:48 +0000
Message-ID: <92605.c656031088@nixpkgs.nixlore.dev>
In-Reply-To: <92605@nixpkgs.nixlore.dev>
References: <92605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92605#issuecomment-656031088
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @stigtsp I manage systems for `perl` developers and maintain infrastructure, but don`t (generally) write much/any myself. Any hints on where to go from here?

Adding PodParser as a propagatedBuildInput for PodCoverage seems like the way to go.

When we bump the default perl to 5.32, Pod::Parser will dissappear from it's Module::CoreList. And misc checks in nix-generate-from-cpan (and likely cpan2nix) will start including it as a dependency for new and updated packages.
