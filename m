From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awscli2: 2.1.35 -> 2.2.1
Date: Sat, 08 May 2021 15:33:03 +0000
Message-ID: <121643.rc628764038@nixpkgs.nixlore.dev>
In-Reply-To: <121643.rc628105369@nixpkgs.nixlore.dev>
References: <121643@nixpkgs.nixlore.dev> <121643.rc628105369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121643#discussion_r628764038
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/awscrt/default.nix b/pkgs/development/python-modules/awscrt/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sha256 = "sha256-G/bf2AzWp8AHL4of0zfX3jIYyTtmTLBIC2ZKiMi19c0=";
> +  };
> +
> +  postPatch = ''
> +    export PATH="${cmake}/bin:$PATH"
> +    export PATH="${gcc10}/bin:$PATH"
> +    export PATH="${perl}/bin:$PATH"
> +  '';

A version of gcc is part of the default stdenv on linux.
Which compiler do we need on darwin? That stdenv comes with clang, which may be ok.
