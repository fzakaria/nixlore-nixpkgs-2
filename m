From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: wrapCCWith without overrideCC results in linking the wrong libstdc++
Date: Mon, 10 Apr 2023 06:17:54 +0000
Message-ID: <225493.c1501445777@nixpkgs.nixlore.dev>
In-Reply-To: <225493@nixpkgs.nixlore.dev>
References: <225493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225493#issuecomment-1501445777
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case 1), you add the wrapped CC to your build inputs? Seems like you then get two `cc` in your environment (one via `stdenv`, the other as an explicit dependency, and the one you wanted is second in the list. Did you check with `nix-shell` or `nix develop` how the environment variables look?

I haven't worked much with custom stdenv so I don't think I can provide much input here.
