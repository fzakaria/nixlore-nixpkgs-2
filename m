From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] thunderbird, thunderbird-bin: 78.4.0 -> 78.4.1
Date: Sun, 08 Nov 2020 07:57:40 +0000
Message-ID: <103075.rc519280497@nixpkgs.nixlore.dev>
In-Reply-To: <103075.patch.66c5e26a2a94@nixpkgs.nixlore.dev>
References: <103075@nixpkgs.nixlore.dev> <103075.patch.66c5e26a2a94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103075#discussion_r519280497
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23401,7 +23401,9 @@ in
>  
>    thunderbird = thunderbird-78;
>    thunderbird-78 = callPackage ../applications/networking/mailreaders/thunderbird {
> -    inherit (rustPackages_1_44) cargo rustc;
> +    # Using older Rust for workaround:
> +    # https://bugzilla.mozilla.org/show_bug.cgi?id=1663715
> +    inherit (rustPackages_1_45) cargo rustc;

Well, default version of rust will surely remain constant on stable branches (and is 1.45 now) and the diff looks a little self-contradictory here ("using older" upgrade)... but I actually don't see any problem in keeping this PR as it is.
