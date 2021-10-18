From: "arcz" <arcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Mon, 18 Oct 2021 15:24:31 +0000
Message-ID: <126990.c945890806@nixpkgs.nixlore.dev>
In-Reply-To: <126990@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#issuecomment-945890806
X-GitHub-Login: arcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only submodule for SDK 2.14 appears to be `openmp` which is patched (https://github.com/intel/linux-sgx/blob/sgx_2.14/external/openmp/0001-Enable-OpenMP-in-SGX.patch) and has a custom Makefile (https://github.com/intel/linux-sgx/blob/sgx_2.14/external/openmp/Makefile). I'm not sure how to massage this into the `llvmPackages_8.openmp` package in a way that it's more useful than the vendored dependency. Simply applying the patch doesn't work as custom SGX headers are needed that are introduced with the patch. @SuperSandro2000 do you have any ideas?
