From: "martiert" <martiert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: Support adding a list of credentials to fido2luks
Date: Thu, 01 Sep 2022 06:53:38 +0000
Message-ID: <188009.rc960281499@nixpkgs.nixlore.dev>
In-Reply-To: <188009.rc959898001@nixpkgs.nixlore.dev>
References: <188009@nixpkgs.nixlore.dev> <188009.rc959898001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188009#discussion_r960281499
X-GitHub-Login: martiert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -148,6 +148,10 @@ let
>             + optionalString dev.bypassWorkqueues " --perf-no_read_workqueue --perf-no_write_workqueue"
>             + optionalString (dev.header != null) " --header=${dev.header}";
>      cschange = "cryptsetup luksChangeKey ${dev.device} ${optionalString (dev.header != null) "--header=${dev.header}"}";
> +    fido2luksCredentials = if (dev.fido2.credential != null) then

Good point. This made it a lot nicer :)
