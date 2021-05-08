From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add dgoss
Date: Sat, 08 May 2021 15:58:00 +0000
Message-ID: <121929.c835411442@nixpkgs.nixlore.dev>
In-Reply-To: <121929@nixpkgs.nixlore.dev>
References: <121929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121929#issuecomment-835411442
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the long run resholve may directly patch things like `which` but for now the best way to handle the GOSS_PATH _with_ resholve would probably be supplying a "prologue" that sets GOSS_PATH. (resholve has options for passing a prologue or epilogue--paths to a file to prepend or append--but it doesn't look like I've documented or given examples outside of the test-suite; you can use it by supplying a `prologue = <path>;` attr to the solution.)

As an aside, I wondered a bit about this being a separate package from goss. I peeked a few place in the goss source and without reading very deeply it looks like some places/instructions will install both while others treat it as optional? Are you separating them for some reason directly related to goss/nixpkgs, or just to work around the awkwardness of resholve's package-oriented nix API?
