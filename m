From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] thunderbird, thunderbird-bin: 68.10.0 -> 78.0 [High security fixes]
Date: Sat, 01 Aug 2020 08:18:04 +0000
Message-ID: <93227.rc463938269@nixpkgs.nixlore.dev>
In-Reply-To: <93227.rc461725101@nixpkgs.nixlore.dev>
References: <93227@nixpkgs.nixlore.dev> <93227.rc461725101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93227#discussion_r463938269
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/default.nix b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
> @@ -223,12 +221,9 @@ stdenv.mkDerivation rec {
> [...]
>      "--enable-js-shell"
>      "--enable-necko-wifi"
> -    "--enable-startup-notification"
>      "--enable-system-ffi"
>      "--enable-system-pixman"
> -    "--enable-system-sqlite"
>  
> -    "--disable-gconf"

`-icu` was there twice.  For the rest I can't see them referenced in the output, so I assume the flags being unsupported means that thunderbird now always bundles those dependencies :-/  I expect we should remove them from build inputs (some time).
