From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Fast nixos test eval
Date: Sun, 07 May 2023 15:18:09 +0000
Message-ID: <230523.rc1186871061@nixpkgs.nixlore.dev>
In-Reply-To: <230523.rc1186867060@nixpkgs.nixlore.dev>
References: <230523@nixpkgs.nixlore.dev> <230523.rc1186867060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230523#discussion_r1186871061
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

Some modules will set something in `nixpkgs.config`, or add an overlay. Wouldn't recommend, but that means that we can't apply this everywhere. I don't mind if "leaky" things like this are repeated. It's good to be reminded of it.
