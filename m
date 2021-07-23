From: "sbellem" <sbellem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Fri, 23 Jul 2021 00:41:47 +0000
Message-ID: <126990.rc675246152@nixpkgs.nixlore.dev>
In-Reply-To: <126990.rc673527872@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev> <126990.rc673527872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#discussion_r675246152
X-GitHub-Login: sbellem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ippcrypto/default.nix b/pkgs/os-specific/linux/ippcrypto/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  pname = "ippcrypto";
> +  version = "ippcp_2020u3";
> +  src = fetchFromGitHub {
> +    owner = "sbellem";
> +    repo = "linux-sgx";
> +    rev = "e6036d6edb4371f2acc64c50b7cb51e9dfa439a4";
> +    sha256 = "0znallianv3lp3y62cfdgp8gacpw516qg8cjxhz8bj5lv5qghchk";
> +    fetchSubmodules = true;

@SuperSandro2000 I am not exactly sure on how to go about to do this. Just to make sure I understand, do you mean that we should not rely on using the dependencies specified in [`.gitmodules`](https://github.com/intel/linux-sgx/blob/master/.gitmodules), but instead fetch these dependencies from `nixpkgs`?

Concretely speaking, there are 4 submodules, and 2 of them are by Intel (dcap & ipp-crypto), meanwhile the other 2 are [`openmp`](https://github.com/NixOS/nixpkgs/blob/3b6c3bee9174dfe56fd0e586449457467abe7116/pkgs/development/compilers/llvm/8/openmp/default.nix) (not sure about the version) and [`oneDNN`](https://github.com/NixOS/nixpkgs/blob/3b6c3bee9174dfe56fd0e586449457467abe7116/pkgs/development/libraries/oneDNN/default.nix).  In both cases, (`openmp` and `onednn`), Intel builds and patches them in their own "custom" way, with an external Makefile maintained under the linux-sgx repo, which itself depends on a `buildenv.mk` file maintained under the same repo.

Not sure if this information helps, and is relevant, but if you could provide a bit of details about what "devendoring" would mean in this context, that would be helpful. Thanks!
