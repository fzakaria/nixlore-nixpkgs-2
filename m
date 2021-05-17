From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: add support for conda binary packages
Date: Mon, 17 May 2021 07:17:57 +0000
Message-ID: <123323.c842073693@nixpkgs.nixlore.dev>
In-Reply-To: <123323@nixpkgs.nixlore.dev>
References: <123323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123323#issuecomment-842073693
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why exactly do you want to get rid of the formats? If your motivation is to reduce complexity in mk-python-derivation.nix, we could offload the logic into individual builders like: buildPythonManylinuxPackage or buildPythonCondaPackage.

The hooks are useful also outside of buildPythonPackage. They were split out so you could have polyglot builders. In my opinion the format hides the hooks too much. I think if you would have to add them explicitly, like makeWrapper in other derivations, there would be more understanding.
