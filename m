From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdatachannel: init at 0.18.5
Date: Mon, 19 Jun 2023 16:56:17 +0000
Message-ID: <237099.rc1234283927@nixpkgs.nixlore.dev>
In-Reply-To: <237099.patch.840afa1db7fc@nixpkgs.nixlore.dev>
References: <237099@nixpkgs.nixlore.dev> <237099.patch.840afa1db7fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237099#discussion_r1234283927
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdatachannel/default.nix b/pkgs/development/libraries/libdatachannel/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    usrsctp
> +  ];
> +
> +  cmakeFlags = [
> +    "-DUSE_NICE=ON"
> +    "-DUSE_SYSTEM_JSON=ON"
> +    "-DUSE_SYSTEM_SRTP=ON"
> +    "-DUSE_SYSTEM_USRSCTP=ON"

```suggestion
    "-DUSE_NICE=ON"
    "-DUSE_SYSTEM_SRTP=ON"
    "-DNO_EXAMPLES=ON"
```
- USE_SYSTEM_JSON/USE_SYSTEM_USRSCTP only exist on the master branch for now
- I'd skip building the examples for now (since it currently requires a vendored nlohmann_json and we don't install them anyway)
