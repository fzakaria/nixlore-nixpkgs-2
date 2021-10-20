From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Wed, 20 Oct 2021 17:27:58 +0000
Message-ID: <140792.c947883508@nixpkgs.nixlore.dev>
In-Reply-To: <140792@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#issuecomment-947883508
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar For most tests I've tried, when counting the time it takes to build the image. Actual test run time is pretty much always faster with an image than over 9p, but when the test runs faster over 9p than the image can be constructed, that point is kind of moot. When this really shines is when accessing / copying large amounts of files from the store, which is what rails apps and the installer tests do. Another use case is for more rapid iteration when writing the tests - unless the machine configuration is changed, the image doesn't need to be rebuilt and the test will run faster per iteration.
