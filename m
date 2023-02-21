From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkYarnPackage: fix uncopied resolutions field
Date: Tue, 21 Feb 2023 14:16:43 +0000
Message-ID: <214952.c1438569411@nixpkgs.nixlore.dev>
In-Reply-To: <214952@nixpkgs.nixlore.dev>
References: <214952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214952#issuecomment-1438569411
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't use IFD on its own, but if something calls these functions with a `packageJSON` that's from a derivation (for instance, if it's from a `fetchurl`-like source), it will be IFD. Presumably SuperSandro2000 is saying this is something that happens in NIxpkgs.

The way I see around this is to add in the `resolutions`  field at build time, probably using `jq`.
