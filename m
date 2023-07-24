From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nitrokey-app2: init at 2.1.2
Date: Mon, 24 Jul 2023 13:14:23 +0000
Message-ID: <243049.c1647888985@nixpkgs.nixlore.dev>
In-Reply-To: <243049@nixpkgs.nixlore.dev>
References: <243049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243049#issuecomment-1647888985
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nrfutil` is a dependency of `pynitrokey` and is required for the Nitrokey 3, though it seems like upstream has removed the dependency by "vendoring" (i.e. copying) the relevant source code into their source tree. So it's likely that the dependency on `nrfutil` could be removed from `pynitrokey`. I'll check whether that's possible in a second PR.

Edit: `pynitrokey` also transitively depends on `pypemicro` which is another unfree package. This is a strong dependency and is actually required, so I don't think we can make `nitrokey-app2` free.
