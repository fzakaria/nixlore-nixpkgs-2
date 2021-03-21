From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bearssl: init at 0.6 & s6-networking bearssl backend
Date: Sun, 21 Mar 2021 21:50:41 +0000
Message-ID: <117136.rc598343387@nixpkgs.nixlore.dev>
In-Reply-To: <117136.rc598323307@nixpkgs.nixlore.dev>
References: <117136@nixpkgs.nixlore.dev> <117136.rc598323307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117136#discussion_r598343387
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bearssl/default.nix b/pkgs/development/libraries/bearssl/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  inherit version;
> +
> +  src = fetchurl {
> +    url = "https://www.bearssl.org/bearssl-${version}.tar.gz";
> +    inherit sha256;
> +  };
> +
> +  outputs = [ "bin" "lib" "dev" "out" ];

`bin` is always expected to come first, the code that needs lib usually knows to default to it.
