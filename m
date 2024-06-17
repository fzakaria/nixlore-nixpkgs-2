From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: extend cc-wrapper and rewrite cudaStdenv to properly solve libstdc++ issues
Date: Mon, 17 Jun 2024 15:55:09 +0000
Message-ID: <226165.c2173777702@nixpkgs.nixlore.dev>
In-Reply-To: <226165@nixpkgs.nixlore.dev>
References: <226165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226165#issuecomment-2173777702
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @nh2! The intention is for opencv and other downstream code to stay as it is, and for the user to pass a modified `cudaPackages` instance where `backendStdenv` would wrap a clang compiler. You use `cudaPackages' = cudaPackages.overrideScope (...)` to make one. We have a bunch of nvcc compatibility checks that we've only currently implemented for gcc. You'd have to carefully disable those if working out of tree or relax the checks to allow clang if contributing to Nixpkgs
