From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] masscan: fix build on darwin
Date: Fri, 19 Nov 2021 23:27:32 +0000
Message-ID: <146664.rc753589706@nixpkgs.nixlore.dev>
In-Reply-To: <146664.rc753588362@nixpkgs.nixlore.dev>
References: <146664@nixpkgs.nixlore.dev> <146664.rc753588362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146664#discussion_r753589706
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/masscan/default.nix b/pkgs/tools/security/masscan/default.nix
> @@ -17,6 +17,11 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-mnGC/moQANloR5ODwRjzJzBa55OEZ9QU+9WpAHxQE/g=";
>    };
>  
> +  postPatch = lib.optionalString stdenv.isDarwin ''

No, because the modified line would not be used on Linux:

https://github.com/robertdavidgraham/masscan/blob/06902c40d1494881c17b7968ef530e1d6bbd320c/Makefile#L41

But it is still a Darwin-only line, that's why I put the condition.
