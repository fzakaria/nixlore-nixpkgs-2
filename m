From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable `config.strictDepsByDefault = true` by default
Date: Fri, 07 Oct 2022 11:04:00 +0000
Message-ID: <178468.c1271447414@nixpkgs.nixlore.dev>
In-Reply-To: <178468@nixpkgs.nixlore.dev>
References: <178468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178468#issuecomment-1271447414
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libxml2 seems to break with `config.strictDepsByDefault = true`. Adding `python` in `nativeBuildInputs` fixes the issue.
I am not really confident to propose this as a patch as I don't understand why this exists: `pythonSupport ? enableShared && stdenv.buildPlatform == stdenv.hostPlatform` (in pkgs/development/libraries/libxml2/default.nix).
