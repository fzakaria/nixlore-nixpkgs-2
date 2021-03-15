From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests.cuda.cuda-{,library-}sample_*: Init at supported CUDA toolkit versions
Date: Mon, 15 Mar 2021 15:00:55 +0000
Message-ID: <115994.c799490057@nixpkgs.nixlore.dev>
In-Reply-To: <115994@nixpkgs.nixlore.dev>
References: <115994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115994#issuecomment-799490057
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK thanks for the info, I'll amend.

> All of this works so well that I'd even be in favour of adding a hook to nixpkgs so that all programs that have cudatoolkit as a nativeBuildInput should receive the /run/opengl-driver/lib rpath similar to autopatchelfhook as soon as they have libcuda.so.1 somewhere in the binary (to catch all cases of dlopen)

you could make the setup hooks `propagatedNativeBuildInputs`; that is for cudatoolkit being a build input which it usually is? (It would also be nice to use multiple outputs to separate tools and libraries).
