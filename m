From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/testing: Switch from black to pyflakes
Date: Sat, 08 May 2021 15:33:39 +0000
Message-ID: <122201.c835404220@nixpkgs.nixlore.dev>
In-Reply-To: <122201@nixpkgs.nixlore.dev>
References: <122201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122201#issuecomment-835404220
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think pyflakes is better than flake8? Or perhaps we should have both?

From https://gitlab.com/pycqa/flake8/-/blob/master/README.rst#flake8:

> Flake8 is a wrapper around these tools:
> 
>     PyFlakes
>     pycodestyle
>     Ned Batchelder's McCabe script

The `pycodestyle` part is the part about enforcing PEP-8, so if we have `pyflakes`, we should have the most useful parts.

Also, I highly doubt that `mccabe` is really useful for `testScript`, since the code complexity *usually* is rather low.
