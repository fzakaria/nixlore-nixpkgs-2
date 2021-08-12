From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thunderbird, thunderbird-bin: 78.12.0 -> 78.13.0 [High securigy fixes]
Date: Thu, 12 Aug 2021 05:56:44 +0000
Message-ID: <133456.rc687409331@nixpkgs.nixlore.dev>
In-Reply-To: <133456.rc687407843@nixpkgs.nixlore.dev>
References: <133456@nixpkgs.nixlore.dev> <133456.rc687407843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133456#discussion_r687409331
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
> @@ -169,7 +169,7 @@ stdenv.mkDerivation {
>  
>    passthru.updateScript = import ./../../browsers/firefox-bin/update.nix {
>      inherit writeScript xidel coreutils gnused gnugrep curl gnupg runtimeShell;
> -    name = "thunderbird-bin-${version}";
> +    pname = "thunderbird-bin";

It is used as a name of a shell script.  Version is not required.

`pkgs/applications/networking/browsers/firefox-bin/update.nix`:
```
in writeScript "update-${pname}" ''
```
