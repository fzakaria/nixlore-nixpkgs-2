From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authenticator: 4.1.6 -> 4.2.0
Date: Sun, 19 Mar 2023 00:35:50 +0000
Message-ID: <217069.c1475049010@nixpkgs.nixlore.dev>
In-Reply-To: <217069@nixpkgs.nixlore.dev>
References: <217069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217069#issuecomment-1475049010
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm some change in master since the last build makes it so it can't find the gtk4 from the override.

Haven't been able to pinpoint the exact change, but it seems the `nixpkgs-review` failed because `wrapGAppsHook4` was suddenly surfacing `gtk4`. That version of `gtk4` got picked up instead of the overridden version. So now I'm overriding `wrapGAppsHook4`'s `gtk4` version for `authenticator` as well and it builds again.
