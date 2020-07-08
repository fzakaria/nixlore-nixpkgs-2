From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-tool: Init at unstable-2020-05-19
Date: Wed, 08 Jul 2020 11:31:26 +0000
Message-ID: <92657.rc451472979@nixpkgs.nixlore.dev>
In-Reply-To: <92657.rc451358134@nixpkgs.nixlore.dev>
References: <92657@nixpkgs.nixlore.dev> <92657.rc451358134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92657#discussion_r451472979
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/cc-tool/default.nix b/pkgs/development/tools/misc/cc-tool/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "Command line tool for the Texas Instruments CC Debugger";
> +    longDescription = ''
> +      cc-tool provides support for Texas Instruments CC Debugger
> +    '';
> +    homepage = "https://github.com/dashesy/cc-tool";
> +    license = licenses.gpl2;
> +    platforms = with platforms; linux;

In my opinion, it is not a serious threat. The CC Debugger is a separate device that needs to be connected to both the host (over USB) and the target device (which needs to be plugged in into the host, too). It is only used to change the firmware, which is probably only done once in most cases.

On the other hand, it won't hurt to keep it restricted. I've added your recommended patch, thanks for testing it on macOS and for the feedback.
