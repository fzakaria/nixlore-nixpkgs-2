From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdatachannel: init at 0.18.5
Date: Tue, 20 Jun 2023 19:15:31 +0000
Message-ID: <237099.rc1235721218@nixpkgs.nixlore.dev>
In-Reply-To: <237099.rc1234254279@nixpkgs.nixlore.dev>
References: <237099@nixpkgs.nixlore.dev> <237099.rc1234254279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237099#discussion_r1235721218
X-GitHub-Login: erdnaxe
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

Thanks! This was the fix I was searching for.
