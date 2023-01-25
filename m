From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fill pkg-configPackages using a script
Date: Wed, 25 Jan 2023 17:52:58 +0000
Message-ID: <212290.c1404008713@nixpkgs.nixlore.dev>
In-Reply-To: <212290@nixpkgs.nixlore.dev>
References: <212290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212290#issuecomment-1404008713
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After discussion with @Ericson2314 we'll also want to use a script to fill a complete set of non-unique packages anyway, so the solution has two parts

 - generate a database for all packages
 - curate the set of default packages from the set of all packages

I'll also note that we may want to switch to a json as the primary data source, which would allow the consumer to do more. Platform-specific exceptions can be overlaid on top of that in Nix, or be represented in the json. Examples: `hidapi`, `wayland`. Both are packages that have a different set of pkg-config modules depending on the platform.
