From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Mon, 12 Oct 2020 21:51:36 +0000
Message-ID: <95542.c707364083@nixpkgs.nixlore.dev>
In-Reply-To: <95542@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#issuecomment-707364083
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The most recent commit allows the sysroot to successfully compile. The problem was that a target may not support tests, which was fixed by adding `doCheck = false`. I also updated a cargoSha256 that was previously left broken.

Next up is making sure the sysroot works after being compiled then figuring out `pkgs/tests`.

EDIT: Redox boots when build using this PR! Next up is writing a test
