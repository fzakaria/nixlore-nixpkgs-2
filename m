From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tandoor-recipes: fix build
Date: Sun, 02 Apr 2023 20:36:00 +0000
Message-ID: <224385.c1493434578@nixpkgs.nixlore.dev>
In-Reply-To: <224385@nixpkgs.nixlore.dev>
References: <224385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224385#issuecomment-1493434578
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you should instead use `packageOverrides` to modify the version of `crispy-forms` used in the package, rather than change the global version.

This is less preferable since `python3Packages.django-crispy-forms` is failing on master right now, and the fix will necessarily introduce `format = "pyproject"` and `setuptools`, and thus will break the overridden one.
