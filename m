From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: Support adding a list of credentials to fido2luks
Date: Wed, 31 Aug 2022 18:32:06 +0000
Message-ID: <188009.rc959898001@nixpkgs.nixlore.dev>
In-Reply-To: <188009.patch.5e4921013b19@nixpkgs.nixlore.dev>
References: <188009@nixpkgs.nixlore.dev> <188009.patch.5e4921013b19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188009#discussion_r959898001
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -148,6 +148,10 @@ let
>             + optionalString dev.bypassWorkqueues " --perf-no_read_workqueue --perf-no_write_workqueue"
>             + optionalString (dev.header != null) " --header=${dev.header}";
>      cschange = "cryptsetup luksChangeKey ${dev.device} ${optionalString (dev.header != null) "--header=${dev.header}"}";
> +    fido2luksCredentials = if (dev.fido2.credential != null) then

you could concat credential and credentials to allow both options at the same time.
If credentials is of type list of string then following expression would allow both:
`fido2luksCredentials = dev.fido2.credentials ++ optional (dev.fido2.credential != null) dev.fido2.credential;`
If fido2luksCredentials is a list of strings, you can easy check for empty list later on.
