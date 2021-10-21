From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: Fix python modules
Date: Thu, 21 Oct 2021 12:06:08 +0000
Message-ID: <142255.rc733607243@nixpkgs.nixlore.dev>
In-Reply-To: <142255.patch.4f16e1e400a9@nixpkgs.nixlore.dev>
References: <142255@nixpkgs.nixlore.dev> <142255.patch.4f16e1e400a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142255#discussion_r733607243
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/metasploit/default.nix b/pkgs/tools/security/metasploit/default.nix
> @@ -24,6 +26,7 @@ in stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ python2 (python3.withPackages (ps: [ ps.requests ])) ];

20 months ago Python was declared EOL. I think that for only one module we shouldn't add Python 2 and stick to Python 3.
