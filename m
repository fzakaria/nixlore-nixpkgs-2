From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdatachannel: init at 0.18.5
Date: Mon, 19 Jun 2023 16:15:04 +0000
Message-ID: <237099.rc1234254279@nixpkgs.nixlore.dev>
In-Reply-To: <237099.patch.840afa1db7fc@nixpkgs.nixlore.dev>
References: <237099@nixpkgs.nixlore.dev> <237099.patch.840afa1db7fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237099#discussion_r1234254279
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdatachannel/default.nix b/pkgs/development/libraries/libdatachannel/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    "-DUSE_SYSTEM_SRTP=ON"
> +    "-DUSE_SYSTEM_USRSCTP=ON"
> +  ];
> +
> +  # FIXME: upstream cmake files shouldn't be relative
> +  postFixup = ''
> +    cp -r $out/lib/libdatachannel.so.0.18.4 $dev/lib/
> +  '';

```suggestion
  postFixup = ''
    # Fix shared library path that will be incorrect on move to "dev" output
    substituteInPlace "$dev/lib/cmake/LibDataChannel/LibDataChannelTargets-release.cmake" \
      --replace "\''${_IMPORT_PREFIX}/lib" "$out/lib"
  '';
```
This pattern turns up a lot when running `git grep _IMPORT_PREFIX`.
