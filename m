From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Wed, 05 Apr 2023 14:22:13 +0000
Message-ID: <223664.c1497577023@nixpkgs.nixlore.dev>
In-Reply-To: <223664@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#issuecomment-1497577023
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, `faiss` is still writing gcc11's libstdc++ to the runpaths, which is ridiculous because the only way it knows that gcc11 exists is through `CMAKE_CUDA_HOST_COMPILER`: https://gist.github.com/SomeoneSerge/c899c04094b25dd647d2d1fb666bb787#file-faiss-ldd-txt-L10

I feel like these ad hoc issues are worth a separate PR. I'm willing to bet this must be caused by some hacks applied upstream
