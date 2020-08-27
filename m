From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modem-manager-gui: 0.0.19.1 -> 0.0.20
Date: Thu, 27 Aug 2020 00:43:26 +0000
Message-ID: <96418.rc477799718@nixpkgs.nixlore.dev>
In-Reply-To: <96418.rc477777400@nixpkgs.nixlore.dev>
References: <96418@nixpkgs.nixlore.dev> <96418.rc477777400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96418#discussion_r477799718
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/modem-manager-gui/default.nix b/pkgs/applications/networking/modem-manager-gui/default.nix
> @@ -18,22 +18,14 @@
> [...]
> -  version = "0.0.19.1";
> +  version = "0.0.20";
>  
>    src = fetchhg {
> -    url = "https://linuxonly@bitbucket.org/linuxonly/modem-manager-gui";
> -    rev = "version ${version}";
> -    sha256 = "11iibh36567814h2bz41sa1072b86p1l13xyj670pwkh9k8kw8fd";
> +    url = "http://hg.code.sf.net/p/modem-manager-gui/code";

It actually doesn't
```
checking outputs of '/nix/store/iswv8scz05hnd68na1h6whxz5hinds5q-hg-archive.drv'...
getting https://hg.code.sf.net/p/modem-manager-gui/code (v0.0.20) into /nix/store/7k55mmphigcpayxwwcr6lw11ib4nb56p-hg-archive
warning: connection security to hg.code.sf.net is disabled per current settings; communication is susceptible to eavesdropping and tampering
abort: http authorization required for https://hg.code.sf.net/p/modem-manager-gui/code
error: --- Error --------------------------------------------------------------------------------------------------------------------------------------------------- nix-build
error: --- Error --- nix-daemon
builder for '/nix/store/iswv8scz05hnd68na1h6whxz5hinds5q-hg-archive.drv' failed with exit code 255; last 3 log lines:
  getting https://hg.code.sf.net/p/modem-manager-gui/code (v0.0.20) into /nix/store/7k55mmphigcpayxwwcr6lw11ib4nb56p-hg-archive
  warning: connection security to hg.code.sf.net is disabled per current settings; communication is susceptible to eavesdropping and tampering
  abort: http authorization required for https://hg.code.sf.net/p/modem-manager-gui/code
```

it probably worked for you because the archive was cached by nix. I had to do `nix-build -A modem-manager-gui.src`. Could you revert back?
