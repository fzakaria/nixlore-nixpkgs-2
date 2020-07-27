From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: some documentation improvements
Date: Mon, 27 Jul 2020 01:10:09 +0000
Message-ID: <93942.rc460600406@nixpkgs.nixlore.dev>
In-Reply-To: <93942.rc460599923@nixpkgs.nixlore.dev>
References: <93942@nixpkgs.nixlore.dev> <93942.rc460599923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93942#discussion_r460600406
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -4,6 +4,8 @@ rec {
> 
>    # Check whenever fileSystem is needed for boot
>    fsNeededForBoot = fs: fs.neededForBoot
> +                        # If you change the list below, please update the
> +                        # documentation for fileSystems.<name?>.neededForBoot
>                       || elem fs.mountPoint [ "/" "/nix" "/nix/store" "/var" "/var/log" "/var/lib" "/etc" ];

Good idea, that makes it easier to maintain the description. By "variable" I guess you just mean a constant, right? I guess you are not proposing to make this user-customizable (since the user can just use `fileSystems.<name?>.neededForBoot` if they want to add to this list).
