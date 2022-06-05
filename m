From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/source-types.nix: remove redundant sourceType
Date: Sun, 05 Jun 2022 15:14:03 +0000
Message-ID: <175498.c1146832109@nixpkgs.nixlore.dev>
In-Reply-To: <175498@nixpkgs.nixlore.dev>
References: <175498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175498#issuecomment-1146832109
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without `fromSource` there would be no way of differentiating between a package that is entirely downloaded binaries and a package which only has some of its dependencies as binaries. See https://github.com/NixOS/nixpkgs/blob/93622759d1b8ac3cf192bc1b13bb4521ece02337/pkgs/tools/security/ghidra/build.nix#L174 vs. https://github.com/NixOS/nixpkgs/blob/93622759d1b8ac3cf192bc1b13bb4521ece02337/pkgs/tools/security/ghidra/default.nix#L75. The practical difference between these two is we have some ability to patch the former if necessary. We should perhaps amend the guidelines to state that a _missing_ or `null` `sourceProvenance` is assumed to be `[ fromSource ]`, whereas an empty list has no special meaning.

What we probably neglected to do is add an equivalent of `allowlistedLicenses` and `blocklistedLicenses` to make this easier to do on a per-`sourceType` basis. Honestly it's a bit of a weird interface IMHO and would be more flexible as a callable function, but it would probably be better to match the license-handling behaviour.
