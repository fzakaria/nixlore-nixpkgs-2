From: "viq" <viq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/admin/salt: Fix with ZeroMQ 23.0.0 and newer
Date: Tue, 19 Jul 2022 21:27:24 +0000
Message-ID: <179930.rc924971273@nixpkgs.nixlore.dev>
In-Reply-To: <179930.rc924957621@nixpkgs.nixlore.dev>
References: <179930@nixpkgs.nixlore.dev> <179930.rc924957621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179930#discussion_r924971273
X-GitHub-Login: viq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/salt/default.nix b/pkgs/tools/admin/salt/default.nix
> @@ -29,6 +30,10 @@ python3.pkgs.buildPythonApplication rec {
>  
>    patches = [
>      ./fix-libcrypto-loading.patch
> +    (fetchpatch {
> +      url = "https://github.com/saltstack/salt/commit/6ec8b90e402ff3fa8f27c7da70ece898592416bc.patch";
> +      sha256 = "a82dcec84d7f2eb5b136ef8112397a1dc1234392741dc6a6db66c868c495eb76";

I have no idea, the first and only place I've looked at is https://nixos.wiki/wiki/Nix_Hash
Changed, seems to build for me.
