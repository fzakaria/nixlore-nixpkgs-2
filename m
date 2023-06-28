From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfposter: move out of python-modules fix build pin pypdf2
Date: Wed, 28 Jun 2023 21:38:51 +0000
Message-ID: <240414.c1612142293@nixpkgs.nixlore.dev>
In-Reply-To: <240414@nixpkgs.nixlore.dev>
References: <240414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240414#issuecomment-1612142293
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We cannot use overrides within the python package set, as that causes conflicts when packages introduce different versions of the same package into the same python environment.

While that might seem unlikely, we don't make exceptions in such cases.
