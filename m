From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosh: support cross compile
Date: Mon, 04 Apr 2022 06:26:24 +0000
Message-ID: <167062.c1087165676@nixpkgs.nixlore.dev>
In-Reply-To: <167062@nixpkgs.nixlore.dev>
References: <167062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167062#issuecomment-1087165676
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added perl back to the buildInputs, as it's a runtime dependency.

Removed the dependency on `perlPackages.IOTty`. That package doesn't cross compile. It's not necessary and works fine without it. Upstream removed it from their debian control file in 1.2.4. Link: https://github.com/mobile-shell/mosh/commit/8290e387af43ed0ed07e3ff9ae338ff624692ae3. The current control file does not depend on it either: https://github.com/mobile-shell/mosh/blob/master/debian/control
