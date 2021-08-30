From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Results of numpy `checkPhase` are ignored
Date: Mon, 30 Aug 2021 21:45:14 +0000
Message-ID: <136238.c908722502@nixpkgs.nixlore.dev>
In-Reply-To: <136238@nixpkgs.nixlore.dev>
References: <136238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136238#issuecomment-908722502
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shouldn't we do:
```
${python.interpreter} -c 'import sys; import numpy; sys.exit(numpy.test("fast", verbose=10))'
```
I'm under the assumption that `numpy.test` just returns one, but that value just gets dropped
