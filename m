From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: add support for conda binary packages
Date: Sat, 22 May 2021 12:51:42 +0000
Message-ID: <123323.c846403993@nixpkgs.nixlore.dev>
In-Reply-To: <123323@nixpkgs.nixlore.dev>
References: <123323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123323#issuecomment-846403993
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now added some test to `pkgs/development/interpreters/python/tests.nix` and added myself to `CODEOWNERS`

>Unless I missed something, these hooks like they will be ran unconditionally. Should we have some test to see if the package in question is a conda package?

Not sure what you mean be `unconditionally`. The hooks are not included by default. Only if you manually add them to `nativeBuildInputs` they will be executed. Do you think it still needs an extra check? The other hooks don't have such checks AFAIK.
