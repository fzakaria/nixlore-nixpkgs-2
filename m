From: "devwout" <devwout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: fix cross compiling extensions
Date: Thu, 02 Feb 2023 15:39:17 +0000
Message-ID: <202041.c1413942988@nixpkgs.nixlore.dev>
In-Reply-To: <202041@nixpkgs.nixlore.dev>
References: <202041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202041#issuecomment-1413942988
X-GitHub-Login: devwout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I just spent quite a bit of time debugging an issue where the Ruby provided by nixpkgs wouldn't compile native extensions anymore. Tracked it down to this PR. Wondering why `CC` defaults to `"1"` now, instead of leaving the existing default? This makes `CC` mandatory in the environment if you want to compile Ruby extensions.
