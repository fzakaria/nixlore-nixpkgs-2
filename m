From: "niknetniko" <niknetniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gramps: 5.1.4 -> 5.1.6
Date: Sun, 03 Sep 2023 20:59:30 +0000
Message-ID: <250953.c1704400368@nixpkgs.nixlore.dev>
In-Reply-To: <250953@nixpkgs.nixlore.dev>
References: <250953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250953#issuecomment-1704400368
X-GitHub-Login: niknetniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can I set the locale during the testing phase? And what should it be set to?

You should be able to fix the tests by using some stuff from #167234, specifically:

1. Set the test inputs: `checkInputs = [ glibcLocales ];`. This will fix the locale-related errors.
2. Import the patch like in https://github.com/NixOS/nixpkgs/pull/167234/files#diff-8da06f16540aff8fbb95f82568035d2d2182ab057a094759929d4cedc1280f83R43-R50. This is necessary, since the fix is only in Gramps 5.2 (which is currently in beta).
