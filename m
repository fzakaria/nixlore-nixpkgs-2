From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] datadog-agent: 7.38.1 -> 7.45.1
Date: Mon, 17 Jul 2023 14:37:09 +0000
Message-ID: <242116.rc1265464952@nixpkgs.nixlore.dev>
In-Reply-To: <242116.rc1256331834@nixpkgs.nixlore.dev>
References: <242116@nixpkgs.nixlore.dev> <242116.rc1256331834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242116#discussion_r1265464952
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dd-agent/datadog-agent.nix b/pkgs/tools/networking/dd-agent/datadog-agent.nix
> @@ -35,7 +35,7 @@ let
>      cmakeFlags = ["-DBUILD_DEMO=OFF" "-DDISABLE_PYTHON2=ON"];
>    };
>  
> -in buildGoModule rec {
> +in buildGo118Module rec {

Unfortunately, we cannot. That results in the same issue with the transitive dep:

```
[flurie@a-m:~/code/github/flurie/nixpkgs]$ ./result/bin/agent 
panic: Something in this program imports go4.org/unsafe/assume-no-moving-gc to declare that it assumes a non-moving garbage collector, but your version of go4.org/unsafe/assume-no-moving-gc hasn't been updated to assert that it's safe against the go1.19 runtime. If you want to risk it, run with environment variable ASSUME_NO_MOVING_GC_UNSAFE_RISK_IT_WITH=go1.19 set. Notably, if go1.19 adds a moving garbage collector, this program is unsafe to use.
```
