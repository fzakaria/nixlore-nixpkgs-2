From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: Add kernel config required for QCA6390 bluetooth (XPS 9310)
Date: Wed, 03 Nov 2021 12:35:11 +0000
Message-ID: <144409.rc741892629@nixpkgs.nixlore.dev>
In-Reply-To: <144409.patch.35e4c0d7503a@nixpkgs.nixlore.dev>
References: <144409@nixpkgs.nixlore.dev> <144409.patch.35e4c0d7503a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144409#discussion_r741892629
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -747,10 +747,17 @@ let
>  
>        BSD_PROCESS_ACCT_V3 = yes;
>  
> +      SERIAL_DEV_BUS = whenAtLeast "4.11" yes; # enables support for serial devices

Does this work?

```suggestion
      SERIAL_DEV_BUS = whenAtLeast "4.11" module; # enables support for serial devices
```
