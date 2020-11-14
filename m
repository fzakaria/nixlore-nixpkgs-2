From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flatbuffers: init at 1.12.0
Date: Sat, 14 Nov 2020 03:09:24 +0000
Message-ID: <103554.rc523366984@nixpkgs.nixlore.dev>
In-Reply-To: <103554.rc522930496@nixpkgs.nixlore.dev>
References: <103554@nixpkgs.nixlore.dev> <103554.rc522930496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103554#discussion_r523366984
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flatbuffers/default.nix b/pkgs/development/python-modules/flatbuffers/default.nix
> @@ -0,0 +1,20 @@
> +{ stdenv
> +, buildPythonPackage
> +, pkgs
> +}:
> +
> +let
> +  flatbuf = pkgs.flatbuffers;

This yields an infinite recursion on my machine. I'm calling this with the following:
```
nix-shell -I nixpkgs=../nixpkgs -p 'python3.withPackages(ps: with ps; [ flatbuffers ])' --show-trace
```

Can you further investigate or explain why I would see an infinite recursion here? 

Edit: It will be faster if I just push it and see if it breaks evaluation, so let me do that prior to any heavy investigating. 

Follow up edit: It appears to have failed, unless you have a better solution I think we have to pass `pkgs`.
