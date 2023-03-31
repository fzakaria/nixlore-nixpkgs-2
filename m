From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Fri, 31 Mar 2023 14:39:10 +0000
Message-ID: <223664.c1492028344@nixpkgs.nixlore.dev>
In-Reply-To: <223664@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#issuecomment-1492028344
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I can see, it's a different failure. The one observed in hercules logs is a libstdc++ mismatch on x86_64-linux with cudaSupport=true. The linked PR addresses aarch64-darwin/M1?

Yes, that's correct. Perhaps I should be more specific: As far as I'm aware, what has happened recently is
* The JAX build has been succeeding for a while but running JAX programs has been failing due to libstdc++ mismatch errors.
* The JAX build was broken on aarch64-darwin which led me to open https://github.com/NixOS/nixpkgs/pull/219778.
* Sometime between opening https://github.com/NixOS/nixpkgs/pull/219778 and now, the JAX actually stopped building successfully on x86_64-linux as well.
* https://github.com/NixOS/nixpkgs/pull/219778 should fix the build on x86_64-linux and aarch64-darwin. It will not fix libstdc++ issues however.

Anyhow, I was assuming that you were commenting build failures with JAX as opposed to runtime libstdc++ failures!
