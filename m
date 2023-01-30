From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't include drvs in disallowedRefs as build-time deps.
Date: Mon, 30 Jan 2023 10:16:43 +0000
Message-ID: <211783.c1408342663@nixpkgs.nixlore.dev>
In-Reply-To: <211783@nixpkgs.nixlore.dev>
References: <211783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211783#issuecomment-1408342663
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would an opt-in flag into derivation() to enable new behaviour be an option? (like `__contentAddressed`)

It would. It would be less useful though since the main issue here is that it's fairly unintuitive, so people will likely overlook it until it actually bites.
Ideally we could warn if the only reference to a path is in one of these attributes, but that would be quite hard to implement because we don't really carry this information along.
