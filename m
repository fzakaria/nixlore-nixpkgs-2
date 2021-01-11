From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: make SECURITY_LOCKDOWN_LSM optional
Date: Mon, 11 Jan 2021 08:34:09 +0000
Message-ID: <109000.rc554886956@nixpkgs.nixlore.dev>
In-Reply-To: <109000.rc554782922@nixpkgs.nixlore.dev>
References: <109000@nixpkgs.nixlore.dev> <109000.rc554782922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109000#discussion_r554886956
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -424,7 +424,7 @@ let
>        MODULE_SIG            = no; # r13y, generates a random key during build and bakes it in
>        # Depends on MODULE_SIG and only really helps when you sign your modules
>        # and enforce signatures which we don't do by default.
> -      SECURITY_LOCKDOWN_LSM = no;
> +      SECURITY_LOCKDOWN_LSM = option no;

Not sure how it works precisely but optional is a function that updates the `no` attrset with `{ optional = true; }` which makes it the setting optional, thus allowing the config file to build despite the kernel not understanding the setting.

I'm pretty sure there's a difference but optionalAttrs would require some not-so-nice syntax that I'd rather avoid and this works just fine. Many other config settings use this too.
