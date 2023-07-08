From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.setupCudaHook: init
Date: Sat, 08 Jul 2023 18:24:40 +0000
Message-ID: <233581.c1627452280@nixpkgs.nixlore.dev>
In-Reply-To: <233581@nixpkgs.nixlore.dev>
References: <233581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233581#issuecomment-1627452280
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge

In terms of fixing those which are failing, do we need to look at generating our own FindCUDAToolkit.cmake module and overwriting whatever the packages have?

I mean, we should probably try to upstream some fixes for CMake -- AFAIK, their FindCUDAToolkit.cmake module doesn't handle redistributables. Their FindCUDA.cmake module is also deprecated in favor of native support for the CUDA language (though most larger, older projects bundle a copy in their source).
