From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.pam is a duplicate of (and breaks the definition of) pythonPackages.python-pam
Date: Mon, 07 Sep 2020 13:13:04 +0000
Message-ID: <97355.c688317405@nixpkgs.nixlore.dev>
In-Reply-To: <97355@nixpkgs.nixlore.dev>
References: <97355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97355#issuecomment-688317405
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that the python-pam probably is referencing the pam python package from the current scope, which I solved in my package by inheriting pkgs.pam from the parent scope.

The reason why pam was created in the first place is because I got confused because of the name and I imagine the reason it was named python-pam by the original author is to solve the inherit issue in another way, namely renaming it.

I'd be in favour of the name "pam" because that's how the module is being called (unless both modules do have differences, then we need both)
