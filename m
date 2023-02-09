From: "adam248" <adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: playwright
Date: Thu, 09 Feb 2023 09:51:47 +0000
Message-ID: <215450.c1423911806@nixpkgs.nixlore.dev>
In-Reply-To: <215450@nixpkgs.nixlore.dev>
References: <215450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215450#issuecomment-1423911806
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a quick second review, I can confirm that the official nix package `playwright` is not really made to be the `playwright` cli tool. It is mainly focused on being the Python library implementation of `playwright` from the [MS playwright for python repo](https://github.com/microsoft/playwright-python/). This is misleading as far as I can tell...
![image](https://user-images.githubusercontent.com/85082674/217777543-1dfc1d5b-a269-4214-bde7-4054fed85b96.png)

As this is a Python library it is not built to be used as a cli tool but rather imported into a Nix-packaged Python project.
Once again, if I have misread anything, please let me know.
I do believe that having a Nix package called just `playwright` that is a Python library is confusing...

EDIT: I was just reading further and I might still be missing a few things...
