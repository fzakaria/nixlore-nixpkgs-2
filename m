From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_11: patch to recognize Genode platform triples
Date: Tue, 16 Feb 2021 10:58:52 +0000
Message-ID: <112990.rc576734035@nixpkgs.nixlore.dev>
In-Reply-To: <112990.rc575816205@nixpkgs.nixlore.dev>
References: <112990@nixpkgs.nixlore.dev> <112990.rc575816205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112990#discussion_r576734035
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/llvm.nix b/pkgs/development/compilers/llvm/11/llvm.nix
> @@ -35,6 +35,8 @@ in stdenv.mkDerivation (rec {
>    src = fetch pname "0a5mb65xa5bal8q6cb37xgkqis2bip87fsafgq3wbsva9cjprn6c";
>    polly_src = fetch "polly" "1smrqm9s0r2g9h0v0nil6y9wn2ih4l5bddk4dhgn538ngc7cxpq8";
>  
> +  patches = [ ./llvm-genode.patch ];

Not yet, there is someone else working on porting the LLVM runtime libraries to Genode, and they want to wait until that is complete. If that doesn't happen before 12, then I don't have a problem with leaving that release unpatched.
