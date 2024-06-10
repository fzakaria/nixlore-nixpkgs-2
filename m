From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beetsPackages.filetote: init at 1.0.1
Date: Mon, 10 Jun 2024 20:10:54 +0000
Message-ID: <257943.c2159198724@nixpkgs.nixlore.dev>
In-Reply-To: <257943@nixpkgs.nixlore.dev>
References: <257943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257943#issuecomment-2159198724
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should rebase your PR again. Python Packaging changed a bit since you created your PR, and you need to take `poetry-core` out of `python3Packages` and add it to the list `build-system`. `pytestCheckHook` also should be taken from `python3Packages`. Those are also the reasons the ofborg-eval failed. filetote can't be properly called due to those changes.
Also, beets has (very recently) been updated to v2.0.0, so this might have broken something as well.
