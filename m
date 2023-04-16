From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.certifi: add support for system-wide cacert
Date: Sun, 16 Apr 2023 22:30:44 +0000
Message-ID: <225294.c1510505920@nixpkgs.nixlore.dev>
In-Reply-To: <225294@nixpkgs.nixlore.dev>
References: <225294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225294#issuecomment-1510505920
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a verbatim copy of what I applied to the certifi package in the python package set. Highly annoyed that kodi ships their own, and we can't share a single package.

Also, why is their certifi package 12 months older than ours. *sigh*

@gador The cacert.pem inside the certifi package is a fallback, that gets used, when no `NIX_SSL_CA_PATH` gets set, which shouldn't be the case, because we propagate cacert's setup-hook, which sets it.
