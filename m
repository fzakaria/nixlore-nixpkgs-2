From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: fix gcc-11 build by disabling a warning
Date: Fri, 17 Sep 2021 06:45:22 +0000
Message-ID: <138202.c921541799@nixpkgs.nixlore.dev>
In-Reply-To: <138202@nixpkgs.nixlore.dev>
References: <138202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138202#issuecomment-921541799
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would be in favor of patching out -Werror. Breaking the build on what is essentially a linter error is a waste of time.

Good point! Switched to `-DMBEDTLS_FATAL_WARNINGS=off` `CMakeLists.txt` knob and dropped existing overrides.
