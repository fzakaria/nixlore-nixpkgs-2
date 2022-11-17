From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Thu, 17 Nov 2022 19:37:06 +0000
Message-ID: <199599.c1319110821@nixpkgs.nixlore.dev>
In-Reply-To: <199599@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#issuecomment-1319110821
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what is the store in the installer prepopulated with. If it had all the build dependencies of its contents, this would not be a problem -- it would always have stdenv in it. If it has only runtime dependencies, then we are already in a lot of trouble: `grep '\.override' nixos -R` in nixpkgs shows many places where a config entry is used to override a parameter of a derivation that build from sources that need to be fetched (and which would be absent from the store in that scenario), regardless of the dependency on stdenv.
