From: "sbellem" <sbellem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] sgx-sdk: improve derivation
Date: Tue, 23 Nov 2021 03:11:16 +0000
Message-ID: <146058.rc754777613@nixpkgs.nixlore.dev>
In-Reply-To: <146058.patch.6c2369d20f72@nixpkgs.nixlore.dev>
References: <146058@nixpkgs.nixlore.dev> <146058.patch.6c2369d20f72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146058#discussion_r754777613
X-GitHub-Login: sbellem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx-sdk/default.nix b/pkgs/os-specific/linux/sgx-sdk/default.nix
> @@ -19,59 +18,63 @@
> [...]
> -  version = "2.14";
> +  version = "2.14.100.2";
>  
>    src = fetchFromGitHub {
>      owner = "intel";
>      repo = "linux-sgx";
> -    rev = "0cea078f17a24fb807e706409972d77f7a958db9";
> +    rev = "sgx_${concatStringsSep "." (take 2 (splitVersion version))}";

If I understand correctly, this will resolve to the tag `sgx_2.14`, instead of using a commit hash. Currently, the tag `sgx_2.14` points to commit [`500517af57da180c721dd0e795fab6c263a8953d`](https://github.com/intel/linux-sgx/commit/500517af57da180c721dd0e795fab6c263a8953d), which is one commit ahead from the previous one ([`0cea078f17a24fb807e706409972d77f7a958db9`](https://github.com/intel/linux-sgx/commit/0cea078f17a24fb807e706409972d77f7a958db9)).

From a reproducible build standpoint this may be problematic because if the tag `sgx_2.14` is updated, a new version will actually correspond to the same nix package for this derivation with version 2.14.100.2. Say someone builds an enclave with commit `0cea078f17a24fb807e706409972d77f7a958db9`, and this gets deployed etc, and now an auditor, wishes to verify the reproducibility of the enclave build, and at the time they do so, the `rev` (`sgx_2.14`) now points to commit `500517af57da180c721dd0e795fab6c263a8953d`.

We run the risk that the two builds would differ for the same tag. Please let me know if my reasoning is flawed. From my understanding I would stick with using the commit hash, to ensure reproducible builds, and to avoid risks related to the tag being mistakenly updated. I would prefer that we manually update the `rev` with a newer commit when there is one, and that we reasonably understand that this newer commit is not going to introduce some regression.
