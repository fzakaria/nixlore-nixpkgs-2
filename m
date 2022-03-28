From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.pyqldb: init at 3.2.2
Date: Mon, 28 Mar 2022 22:40:45 +0000
Message-ID: <165871.c1081223167@nixpkgs.nixlore.dev>
In-Reply-To: <165871@nixpkgs.nixlore.dev>
References: <165871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165871#issuecomment-1081223167
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your review @SuperSandro2000 , I was learning about a lot of nice Python packaging concepts I was not aware about. I think I have made all your suggestions now, however, it seemed problematic getting rid of the `pytest-runner` from the `checkInputs`.

The following packages fail the tests if I remove that, even though I have the `pytestCheckHook`.
- amazon-ion
- ionhash
- jsonconversion

They fail with a message like:
```
distutils.errors.DistutilsError: Command '['/nix/store/hb1lzaisgx2m9n29hqhh6yp6hasplq1v-python3-3.9.10/bin/python3.9', '-m', 'pip', '--disable-pip-version-check', 'wheel', '--no-deps', '-w', '/build/tmpiug7ozod', '--quiet', 'pytest-runner']' returned non-zero exit status 1.
```
