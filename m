From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/trafficserver: init
Date: Mon, 12 Apr 2021 14:57:00 +0000
Message-ID: <119172.rc611704831@nixpkgs.nixlore.dev>
In-Reply-To: <119172.rc611244390@nixpkgs.nixlore.dev>
References: <119172@nixpkgs.nixlore.dev> <119172.rc611244390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119172#discussion_r611704831
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/trafficserver/default.nix b/pkgs/servers/http/trafficserver/default.nix
> @@ -0,0 +1,185 @@
> [...]
> +    substituteInPlace configure --replace '/usr/bin/file' '${file}/bin/file'
> +  '' + lib.optionalString stdenv.isLinux ''
> +    substituteInPlace configure --replace \
> +      '/usr/include/linux' '${linuxHeaders}/include/linux'
> +  '' + lib.optionalString stdenv.isDarwin ''
> +    # 'xcrun leaks' probably requires non-free XCode
> +    substituteInPlace iocore/net/test_certlookup.cc --replace \
> +      'xcrun leaks' 'true'

Fixed.
