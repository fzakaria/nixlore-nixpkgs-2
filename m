From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustCrate + strip produces invalid rlib on Darwin
Date: Tue, 28 Feb 2023 10:14:44 +0000
Message-ID: <218712.c1447914272@nixpkgs.nixlore.dev>
In-Reply-To: <218712@nixpkgs.nixlore.dev>
References: <218712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218712#issuecomment-1447914272
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One [promising suggestion](https://github.com/NixOS/nixpkgs/pull/34227#discussion_r163770892) from @LnL7 is to add a `stripExcludes` list, which would be used to exclude specific files via `find` arguments. The most correct fix seems to be "don't ever strip .rlib files", so it's a natural use case for this feature.
