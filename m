From: "marzipankaiser" <marzipankaiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffeine-ng: 3.5.1 -> 4.0.2
Date: Mon, 25 Jul 2022 12:28:08 +0000
Message-ID: <181628.rc928827045@nixpkgs.nixlore.dev>
In-Reply-To: <181628.patch.44916a6f49d8@nixpkgs.nixlore.dev>
References: <181628@nixpkgs.nixlore.dev> <181628.patch.44916a6f49d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181628#discussion_r928827045
X-GitHub-Login: marzipankaiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/caffeine-ng/default.nix b/pkgs/tools/X11/caffeine-ng/default.nix
> @@ -1,53 +1,90 @@
> [...]
>  
> -  postPatch = ''
> -    substituteInPlace caffeine/inhibitors.py \
> -      --replace 'os.system("xset' 'os.system("${xset}/bin/xset' \
> -      --replace 'os.system("xautolock' 'os.system("${xautolock}/bin/xautolock' \
> -      --replace 'os.system("pgrep' 'os.system("${procps}/bin/pgrep' \
> -      --replace 'os.system("xscreensaver-command' 'os.system("${xscreensaver}/bin/xscreensaver-command'
> -  '';

Did you have a special reason for removing this?
On my machine, this makes e.g. `xautolock` lock the screen despite `caffeine-ng` being enabled, if `xautolock` is not in the `$PATH` for `caffeine-ng` (I haven't tested it with `xautolock` installed globally).
