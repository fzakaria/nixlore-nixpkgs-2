From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: fix on aarch64-linux by using GCC 11 and passing `-lgcc`
Date: Thu, 05 Jan 2023 13:56:00 +0000
Message-ID: <209113.rc1062499446@nixpkgs.nixlore.dev>
In-Reply-To: <209113.rc1062468430@nixpkgs.nixlore.dev>
References: <209113@nixpkgs.nixlore.dev> <209113.rc1062468430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209113#discussion_r1062499446
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
> @@ -1,6 +1,8 @@
>  cargoSetupPostUnpackHook() {
>      echo "Executing cargoSetupPostUnpackHook"
>  
> +    export NIX_LDFLAGS+=" @aarch64LinuxGccWorkaround@"

Background is provided both in the commit message + where this substitution is defined. I'm not sure if adding a duplicate comment is worthwhile?
