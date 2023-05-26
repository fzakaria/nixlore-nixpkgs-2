From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: fix `projectReferences = [ ... ]`
Date: Fri, 26 May 2023 22:06:16 +0000
Message-ID: <234235.c1565010382@nixpkgs.nixlore.dev>
In-Reply-To: <234235@nixpkgs.nixlore.dev>
References: <234235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234235#issuecomment-1565010382
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading the test, are you sure this will verify the behavior of `projectReferences`? As currently it looks like its replacing the dependency with the same file.

One idea could be to use 2 seperate library files that respectively print `"Failed"` for local, and `"Passed"` for the nix packaged one. That we can check against to see if it used its local or the `projectReferences` version?
