From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.xontrib-*: init at various
Date: Wed, 10 Apr 2024 04:12:05 +0000
Message-ID: <241386.c2046506921@nixpkgs.nixlore.dev>
In-Reply-To: <241386@nixpkgs.nixlore.dev>
References: <241386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241386#issuecomment-2046506921
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres I'm not sure it's appropriate to handle them as standalone packages. Because of the way Xonsh detects plugins, they cannot be complete Python packages (i.e. they are forbidden from creating the `__init__.py` file in the root of the xontrib directory because Xonsh creates that. Although they are distributed as Python packages, they are not able to be installed and used independently as a result.

I am happy to contribute a module if that would be a better place than the `withXontribs` model which I shamelessly pulled from Python. But I'm not sure that putting the Xontrib packages in their own space is appropriate, either, as they are completely useless in the absence of Xonsh. Installable, yes. But useful, no.
