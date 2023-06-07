From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update-python-libraries: always check PyPI
Date: Wed, 07 Jun 2023 19:17:35 +0000
Message-ID: <230747.c1581375017@nixpkgs.nixlore.dev>
In-Reply-To: <230747@nixpkgs.nixlore.dev>
References: <230747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230747#issuecomment-1581375017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I should have mentioned an alternative: instead of adding a new `meta` attribute, I could just change the affected packages' `pname`s to equal their PyPI names. This would be simpler, but I don't know if changing a package's `pname` is something to be done lightly.

Changing pname can be done extremely lightly but we normalize it according to PEP (forgot the number). Why can't we used the inputs used by the fetcher? Why do we check pypi for new releases if we fetch from github? If upstream is manually uploading there could totally be out of sync.
