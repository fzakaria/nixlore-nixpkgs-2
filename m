From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongoose: unbreak on aarch64-darwin
Date: Tue, 27 Dec 2022 11:50:18 +0000
Message-ID: <207945.rc1057633413@nixpkgs.nixlore.dev>
In-Reply-To: <207945.patch.c549ba2a2724@nixpkgs.nixlore.dev>
References: <207945@nixpkgs.nixlore.dev> <207945.patch.c549ba2a2724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207945#discussion_r1057633413
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mongoose/default.nix b/pkgs/development/libraries/science/math/mongoose/default.nix
> @@ -16,17 +19,27 @@ stdenv.mkDerivation rec {
>      sha256 = "0ymwd4n8p8s0ndh1vcbmjcsm0x2cc2b7v3baww5y6as12873bcrh";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/ScottKolo/Mongoose/commit/39f4a0059ff7bad5bffa84369f31839214ac7877.patch";

Adding a descriptive `name` would be helpful (e.g. `name = "disable-coverage-option"`)
Can it be removed with the next release (maybe add a comment here)?
