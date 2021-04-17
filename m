From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cryptography: Update Cargo hash
Date: Sat, 17 Apr 2021 07:18:32 +0000
Message-ID: <119640.rc615220203@nixpkgs.nixlore.dev>
In-Reply-To: <119640.rc615214401@nixpkgs.nixlore.dev>
References: <119640@nixpkgs.nixlore.dev> <119640.rc615214401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119640#discussion_r615220203
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
> @@ -33,7 +33,7 @@ buildPythonPackage rec {
>      inherit src;
>      sourceRoot = "${pname}-${version}/${cargoRoot}";
>      name = "${pname}-${version}";
> -    sha256 = "1wisxmq26b8ml144m2458sgcbk8jpv419j01qmffsrfy50x9i1yw";
> +    sha256 = "1m6smky4nahwlp4hn6yzibrcxlbsw4nx162dsq48vlw8h1lgjl62";

I think this may be caused by: https://github.com/rust-lang/cargo/pull/9131

It seems that this was fixed in 1.51:

https://github.com/rust-lang/cargo/compare/75d5d8cf...rust-1.51.0

So, at the very least, we should update `cargoSha256`s treewide. However, I wonder if we should take this opportunity to normalize permissions to avoid that this happens in the future?
