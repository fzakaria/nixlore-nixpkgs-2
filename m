From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pmbootstrap: init at 1.30.0
Date: Sat, 08 May 2021 09:51:46 +0000
Message-ID: <118444.c835255105@nixpkgs.nixlore.dev>
In-Reply-To: <118444@nixpkgs.nixlore.dev>
References: <118444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118444#issuecomment-835255105
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I experimented around the tests and made 'experiment' commit separately to evaluate the usefulness. Few observations:

- pmb_test module is not automatically copied over by buildPythonApplication so it needs to be copied separately via fetchGit
- quite a few extra packages are required for tests, including sudo access. I am not sure whether it can be solved fully, but I have included as many test package dependencies as I could find.
- Many tests require network access, which cannot be provided during sandboxed build

As a result, I would ask to disable tests altogether. With the new commit I have enabled verbose o/p for pytest, so please verify if possible so I can either disable tests or make corrections.
