From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Fast nixos test eval
Date: Sun, 07 May 2023 14:58:15 +0000
Message-ID: <230523.rc1186867922@nixpkgs.nixlore.dev>
In-Reply-To: <230523.rc1186867060@nixpkgs.nixlore.dev>
References: <230523@nixpkgs.nixlore.dev> <230523.rc1186867060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230523#discussion_r1186867922
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -77,7 +98,7 @@ in {
>  
>    _3proxy = runTest ./3proxy.nix;
>    aaaaxy = runTest ./aaaaxy.nix;
> -  acme = runTest ./acme.nix;
> +  acme = runTest { imports = [ ./acme.nix readOnlyPkgs ]; };

I think that would be best, but I can't speak for everyone.
Most tests aren't in `runTest` style yet, and I don't know if everyone wants to switch their test to it.
Doing it for `handleTest` is too complicated for me. Too many callbacks and alternate ways to invoke stuff.
