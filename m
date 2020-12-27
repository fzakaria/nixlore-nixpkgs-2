From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] raspberrypi: update firmware, linux, tools to latest (~2020-12-01)
Date: Sun, 27 Dec 2020 14:40:04 +0000
Message-ID: <107637.rc549121178@nixpkgs.nixlore.dev>
In-Reply-To: <107637.patch.6f7478718045@nixpkgs.nixlore.dev>
References: <107637@nixpkgs.nixlore.dev> <107637.patch.6f7478718045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107637#discussion_r549121178
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-rpi.nix b/pkgs/os-specific/linux/kernel/linux-rpi.nix
> @@ -22,10 +23,21 @@ lib.overrideDerivation (buildLinux (args // {
> [...]
> +  '';
> +
>    features = {
>      efiBootStub = false;
>    } // (args.features or {});
>  
> +  extraConfig = ''
> +    # From #97883. Testing to see if this fixes compile issue

Is this comment still accurate? We should have tested for this to build, and if it does, remove it.
