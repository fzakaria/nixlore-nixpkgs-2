From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docs: Questions about maintaining CUDA-related packaging
Date: Mon, 27 Feb 2023 12:25:14 +0000
Message-ID: <217780.c1446239870@nixpkgs.nixlore.dev>
In-Reply-To: <217780@nixpkgs.nixlore.dev>
References: <217780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217780#issuecomment-1446239870
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further on multiple outputs and downstream packages expecting "things in one place"

It seems that NVidia ships at least pkg-config files with all of the redist packages.
In practice, however, people use `FindCUDAToolkit.cmake` if we're lucky, `FindCUDA.cmake` if we're less lucky, or bazel if they positively decided to torture us 🙃 . They all discover cuda components through using various single-throw-all-in-location variables, e.g. `CUDAToolkit_ROOT`, `CUDA_HOME`, etc

It would be nice to have individual cmake targets/components for different pieces of cuda so that we could avoid `symlinkJoin`. I think we can consider at least opening an issue at https://github.com/NVIDIA/build-system-archive-import-examples/issues if we come up with a reasonable way to organize these things


(Maybe @kmittman would have some hints?)
