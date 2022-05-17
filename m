From: "kingarrrt" <kingarrrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Results of numpy `checkPhase` are ignored
Date: Tue, 17 May 2022 22:14:48 +0000
Message-ID: <136238.c1129367585@nixpkgs.nixlore.dev>
In-Reply-To: <136238@nixpkgs.nixlore.dev>
References: <136238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136238#issuecomment-1129367585
X-GitHub-Login: kingarrrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually `numpy.test` returns `bool`, so it should be:

`${python.interpreter} -c 'import sys; import numpy; sys.exit(0 if numpy.test("fast", verbose=10) else 1)'`
