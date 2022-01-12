From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamrt copy of libcurl-gnutls.so.4 segfaults when used in steam fhs-env
Date: Wed, 12 Jan 2022 08:08:42 +0000
Message-ID: <154479.c1010753103@nixpkgs.nixlore.dev>
In-Reply-To: <154479@nixpkgs.nixlore.dev>
References: <154479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154479#issuecomment-1010753103
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the issue description with a better write up of the problem. My poor understanding is roughly: 
- curl defines multiple outputs
- steam (and several other packages) that want curl with `gnu tls` so they define an override as a one-liner
- those one-liners result in referencing just the first output of the curl derivation the `.bin` output ([first](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/networking/curl/default.nix#L60) entry in outputs)
- that leaves behind anything in the `.out` output (at least in fhs-envs)
- code actually using gnutls call paths will crash when it can't actually find reference `libcurl-gnutls.so*` (at least in fhs-envs)

I would like to know the correct way to reference both outputs so it's obvious to others what's going on. (description has an not great example). I also would like know if this is a problem for other derivations using the gnutls override pattern that _aren't_ using `buildFHSUserEnv.
