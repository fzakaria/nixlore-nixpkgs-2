From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] backintime-qt4: unbreak
Date: Mon, 02 Nov 2020 02:46:25 +0000
Message-ID: <102417.c720206995@nixpkgs.nixlore.dev>
In-Reply-To: <102417@nixpkgs.nixlore.dev>
References: <102417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102417#issuecomment-720206995
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to restore the `meta` attribute to compile things on hydra. I suggest replacing your commit with a complete revert of 119570cd837505e3fad7688bbf64bef650f34736. You would also need to patch the build system to not try to write to `/nix/store` (see commit message for the original commit)
