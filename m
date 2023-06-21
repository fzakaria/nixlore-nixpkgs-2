From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdatachannel: init at 0.18.5
Date: Wed, 21 Jun 2023 06:01:45 +0000
Message-ID: <237099.rc1236421477@nixpkgs.nixlore.dev>
In-Reply-To: <237099.rc1234277836@nixpkgs.nixlore.dev>
References: <237099@nixpkgs.nixlore.dev> <237099.rc1234277836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237099#discussion_r1236421477
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdatachannel/default.nix b/pkgs/development/libraries/libdatachannel/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-DUSE_NICE=ON"
> +    "-DUSE_SYSTEM_JSON=ON"
> +    "-DUSE_SYSTEM_SRTP=ON"
> +    "-DUSE_SYSTEM_USRSCTP=ON"
> +  ];
> +

> The advantage is that if we update usrsctp in nixpkgs, then libdatachannel will also get that updated version.

libdatachannel won't work with the latest version of usrsctp and there's no new releases for usrsctp to update to, so that's not a good idea. If libdatachannel is tested with their development version of usrsctp, then we should stick to the one they ship, but not update it for everyone.
