From: "nielsegberts" <nielsegberts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python-prctl
Date: Wed, 07 Jun 2023 12:12:20 +0000
Message-ID: <236443.c1580683199@nixpkgs.nixlore.dev>
In-Reply-To: <236443@nixpkgs.nixlore.dev>
References: <236443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236443#issuecomment-1580683199
X-GitHub-Login: nielsegberts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe the extension does not get build anymore, or we're testing against the source, not the build result.

It does seem to be in the wrong directory. It looks for the existence of a directory called `/build/python-prctl-1.8.1/build/lib.linux-x86_64-3.9`, but only `bdist.linux-x86_64`, `lib.linux-x86_64-cpython-39` and `temp.linux-x86_64-cpython-39` exist.

I'm going to attempt patching it.

For added context. I don't think anything in nixpkgs depends on python-prctl anymore. But I was looking into packaging picarmera2 (https://github.com/NixOS/nixpkgs/issues/230426) which depends on python-prctl.
