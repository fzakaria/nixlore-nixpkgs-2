From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add option to control how pam_unix hashes passwords
Date: Sat, 01 Apr 2023 12:56:14 +0000
Message-ID: <208603.rc1155107779@nixpkgs.nixlore.dev>
In-Reply-To: <208603.patch.5d7cd2ddb06a@nixpkgs.nixlore.dev>
References: <208603@nixpkgs.nixlore.dev> <208603.patch.5d7cd2ddb06a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208603#discussion_r1155107779
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1184,6 +1184,19 @@ in
>        };
>      };
>  
> +    security.pam.unixAuthArgs = mkOption {
> +      default = "sha512";

```suggestion
      default = "yescrypt";
```

The actual default on unstable right now.

And somewhat plausible alternatives:

https://github.com/besser82/libxcrypt/blob/v4.4.33/lib/hashes.conf#L42-L47

Most everyone should migrate away from sha512crypt to a more recent KDF that includes additional hardness properties.
