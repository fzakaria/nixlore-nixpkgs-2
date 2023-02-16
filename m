From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openmm
Date: Thu, 16 Feb 2023 15:02:18 +0000
Message-ID: <216577.c1433225102@nixpkgs.nixlore.dev>
In-Reply-To: <216577@nixpkgs.nixlore.dev>
References: <216577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216577#issuecomment-1433225102
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, here is the associated hydra build: https://hydra.nixos.org/build/209308865
Interestingly this looks like a compiler bug. It does build flawlessly with the `clangStdenv` and some OpenCL module seems to be responsible. If I disable the OpenCL support in OpenMM everything works fine also with gcc. Unfortunately I couldn't find any good candidate between c81cb0 and cc4437 that would be obvious. Also does not work with older GCC versions (e.g. gcc9Stdenv), while it does on aarch64 as is. I will build all the commit between c81cb0 and cc4437 and see which one breaks OpenMM. The worst case scenario would be disabling OpenCL for the moment.
