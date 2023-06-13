From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Tue, 13 Jun 2023 16:25:25 +0000
Message-ID: <225401.c1589643916@nixpkgs.nixlore.dev>
In-Reply-To: <225401@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#issuecomment-1589643916
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I got it now.  I believe there are 3 ways to fix this:

1. Remove the `composer validate` from the builder
2. Submit a pull request against the upstream project, explaining that running `composer validate` against their `composer.json` is throwing an error
3. Create a patch to be included in the wrapper (`patches = [ ./add-name-and-description.patch ];`)

By far, the second solution is the best for me.

We should also open an issue in https://github.com/composer/composer and ask them more information. Is the documentation wrong or the Validate command's logic ?
