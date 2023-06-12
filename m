From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Mon, 12 Jun 2023 23:27:27 +0000
Message-ID: <225401.c1588244245@nixpkgs.nixlore.dev>
In-Reply-To: <225401@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#issuecomment-1588244245
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah i more than could. :D Would you like me to use the PR here, or open a separate issue in your repository?

But the brief is, when i originally started packaging kbin with `composer2nix`, Symfony Flex would throw errors about not being able to fetch certain urls with CurlDownloader. Specifically `https://raw.githubusercontent.com/symfony/recipes/flex/main/index.json`. By going backwards it seems related to the fact [Symfony Flex is defaulting to fetch this file internally](https://github.com/symfony/flex/blob/3c9c3424efdafe33e0e3cfb5e87e50b34711fedf/src/Downloader.php#L31C19-L33) at every command invocation? 

I have not attempted to package with this PR yet, so i do not know if this build issue was because `composer2nix` simply couldn't package from `symfony.lock` or if this hints at a deeper architectural flaw (for us) with Flex, as this fetching does not seem to be based on lock files, unless we pre-download its cache?
