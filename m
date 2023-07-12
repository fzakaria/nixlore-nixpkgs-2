From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: foundationdb java client native library missing
Date: Wed, 12 Jul 2023 07:41:36 +0000
Message-ID: <242576.c1632008843@nixpkgs.nixlore.dev>
In-Reply-To: <242576@nixpkgs.nixlore.dev>
References: <242576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242576#issuecomment-1632008843
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why doesn't the service definition install the whole package?

The `foundationdb` is a multi-output package, meaning that `foundationdb.lib` would only be retrieved if it's determined at build time to be a runtime dependency of `foundationdb.out`. This is probably not the case at present.

> Shouldn't the package definition properly set the LD_LIBRARY_PATH variable so that it's available to any program that wants to use it?

The pattern is strongly discouraged, see [here](https://discourse.nixos.org/t/set-ld-library-path-globally-configuration-nix/22281). In my opinion, this can be problematic if multiple versions of a package are installed.
