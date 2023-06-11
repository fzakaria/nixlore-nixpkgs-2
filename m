From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Sun, 11 Jun 2023 22:50:45 +0000
Message-ID: <234651.c1586365112@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-1586365112
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The packages doesn't evaluate after rebasing onto recent revision of the master branch, complaining that `passthru.pythonDisabled` is missing.

I suspect that someone uses overrideAttrs against python packages but accidentally discard passthru attributes from `previousAttrs`.

Update:

1.  Tolerate the attribute `pythonDisabled` being missing with a `lib.warn` warning.
2.  Find the package that causes the attribute missing (`apache-airflow`) and fix the overriding.
