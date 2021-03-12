From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturinBuildHook: specify python interpreter
Date: Fri, 12 Mar 2021 07:42:29 +0000
Message-ID: <116001.rc592967243@nixpkgs.nixlore.dev>
In-Reply-To: <116001.rc592957524@nixpkgs.nixlore.dev>
References: <116001@nixpkgs.nixlore.dev> <116001.rc592957524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116001#discussion_r592967243
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/maturin-build-hook.sh b/pkgs/build-support/rust/hooks/maturin-build-hook.sh
> @@ -19,6 +19,7 @@ maturinBuildHook() {
>          --target @rustTargetPlatformSpec@ \
>          --manylinux off \
>          --strip \
> +        --interpreter $(command -v python) \

However, its probably better to hardcode the interpreter with a substitution, because there are alternative Python interpreters, such as `pypy`.
