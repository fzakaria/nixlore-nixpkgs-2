From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage: tries to install axios but it's not in the npmDeps causing `ENOTCACHED`
Date: Mon, 18 Sep 2023 15:12:48 +0000
Message-ID: <253879.c1723658981@nixpkgs.nixlore.dev>
In-Reply-To: <253879@nixpkgs.nixlore.dev>
References: <253879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253879#issuecomment-1723658981
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, understood, thank you for the report! I greatly appreciate these quality reports for issues to fix and reduce friction with npm packages

The above PR should fix the immediate issue with this package (aside from the upstream lockfile being busted and needing to be replaced...). I just happened to notice it didn't install bins, but that's not an issue on our end

The rest is mostly up to documenting quirks, like that having sharp as a dependency means the derivation needs pkg-config and vips added
