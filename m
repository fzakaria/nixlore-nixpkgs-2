From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: add api version for automation tools
Date: Wed, 11 Nov 2020 10:27:59 +0000
Message-ID: <103401.c725341100@nixpkgs.nixlore.dev>
In-Reply-To: <103401@nixpkgs.nixlore.dev>
References: <103401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103401#issuecomment-725341100
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it should always be assumed that a user uses all possible arguments.
If a change in the API requires users to update their code to prevent breakage, then the version should be increased.

A renaming of an argument falls in that category.

Adding an argument ... only if its a mandatory one.
Removing an argument is also fine, as long as it stays backwards compatible.

I think, in case of uncertainty, it's better to increase it than not to increase it.

An alternative might be to not use a version number, but make the function arguments discoverable, or automatically compute some kind of signature on the function argument names.
