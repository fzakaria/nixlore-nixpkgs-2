From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build any nodePackages_latest package: ENOTCACHED
Date: Thu, 21 Jul 2022 10:07:18 +0000
Message-ID: <132456.c1191297625@nixpkgs.nixlore.dev>
In-Reply-To: <132456@nixpkgs.nixlore.dev>
References: <132456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132456#issuecomment-1191297625
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see it hasn't been mentioned here, but until node2nix can emit `lockfileVersion: 2` you can work around this issue by disabling the `npm install` step via setting `dontNpmInstall = true` on the package (which, as I understand it, is mostly for sanity checking the dependencies and is not strictly required in most cases)

Ref: <https://github.com/svanderburg/node2nix#disabling-running-npm-install>
