From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-horizon-client: 2006 -> 2012
Date: Mon, 25 Jan 2021 15:11:39 +0000
Message-ID: <110780.rc563797989@nixpkgs.nixlore.dev>
In-Reply-To: <110780.rc563790415@nixpkgs.nixlore.dev>
References: <110780@nixpkgs.nixlore.dev> <110780.rc563790415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110780#discussion_r563797989
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/vmware-horizon-client/default.nix b/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
> @@ -32,10 +63,14 @@ let
>        # Deleting the bundled library is the simplest way to force it to use our version.
>        rm -f "$out/lib/vmware/gcc/libstdc++.so.6"
>  
> +      # This libjpeg library interferes with Chromium, so we will be using ours instead.
> +      rm -f $out/lib/vmware/libjpeg.*

I removed the `-f` from both that, and the above `rm` commands. It seems to work, so seems fine by me.
