From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: option to determine SOURCE_DATE_EPOCH in fetchers
Date: Sat, 23 Nov 2024 20:35:10 +0000
Message-ID: <256270.c2495647472@nixpkgs.nixlore.dev>
In-Reply-To: <256270@nixpkgs.nixlore.dev>
References: <256270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256270#issuecomment-2495647472
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_I'm sorry for accidentally closing the PR. That was a misclick..._

> IMHO a better solution would be to record the timestamp in the Nix expressions (or a JSON) and have the automated updater populate it. This moves the impure timestamp logic into the updater which IMHO is where it belongs. We'd also have access to such values at the expression level without IFD that way.

I also see this as the preferred way to handle cases like this. Would using the already respected `SOURCE_DATE_EPOCH` attr and adapting the update scripts like [update-source-verion](https://github.com/NixOS/nixpkgs/blob/master/pkgs/common-updater/scripts/update-source-version) to optionally update that attr also be the way forward here?
