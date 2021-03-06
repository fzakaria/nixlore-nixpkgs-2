From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [21.05] Python release Items
Date: Sat, 06 Mar 2021 17:02:37 +0000
Message-ID: <115272.c791990185@nixpkgs.nixlore.dev>
In-Reply-To: <115272@nixpkgs.nixlore.dev>
References: <115272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115272#issuecomment-791990185
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we bump the python package sets to python3.8 and 3.9?

Yes, major updates are still needed. Its just a lot of work again. Core packages such as sphinx and security issue prone packages such as requests need to be updated.

> Is there any additional work needed for the 21.05 release in regards to python?

Then, in order of importance:

1. The default interpreter needs to be changed to 3.9. Now that astroid has been updated to 2.5.0 on staging, I think that will work out. 
2. Get rid of `python setup.py test` wherever that is used, because support for it was removed from `setuptools`.
3. Make `pyproject` the default `format`.
