From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDotnetModule: restore and build testProjectFile
Date: Wed, 22 Dec 2021 09:26:48 +0000
Message-ID: <151468.c999421800@nixpkgs.nixlore.dev>
In-Reply-To: <151468@nixpkgs.nixlore.dev>
References: <151468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151468#issuecomment-999421800
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please fix build failure of `jackett` on x86_64-darwin: https://github.com/NixOS/nixpkgs/pull/151468/checks?check_run_id=4588836733

The `jackett` also fail on aarch64-darwin, but that is because we don't have mono there, let's track that in a separate issue: https://github.com/NixOS/nixpkgs/issues/151720

Maybe we can just set `doCheck = !(stdenv.isDarwin && stdenv.isAarch64); # mono is not available on aarch64-darwin` ?
