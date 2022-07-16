From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ndi: 4 -> 5.5.1
Date: Sat, 16 Jul 2022 18:35:21 +0000
Message-ID: <181614.rc922708611@nixpkgs.nixlore.dev>
In-Reply-To: <181614.patch.87b25db2ac94@nixpkgs.nixlore.dev>
References: <181614@nixpkgs.nixlore.dev> <181614.patch.87b25db2ac94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181614#discussion_r922708611
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ndi/default.nix b/pkgs/development/libraries/ndi/default.nix
> @@ -1,15 +1,16 @@
> [...]
> +  majorVersion = builtins.head (builtins.splitVersion version);
> +  installerName = "Install_NDI_SDK_v${majorVersion}_Linux";
>  
>    src = requireFile rec {
> -    name    = "InstallNDISDK_v${version}_Linux.tar.gz";
> -    sha256  = "181ypfj1bl0kljzrfr6037i14ykg2y4plkzdhym6m3z7kcrnm1fl";
> +    name    = "${installerName}.tar.gz";
> +    sha256  = "1ypkk2861m21v3ysjmwfwqz2pghc3bbmh4v80nkv983wb7yqmjlv";

I seem to be getting a different SHA from the copy I downloaded..

```bash
~/Downloads nix-prefetch-url file://$PWD/Install_NDI_SDK_v5_Linux.tar.gz
path is '/nix/store/wazxnlqzjfjn59racpj3ahda43vnnsny-Install_NDI_SDK_v5_Linux.tar.gz'
07mgvd823psks359qs6wm3f6dfk0265arzjx19x10si7ms9x8wnm
```
Unfortunately, only the major version is displayed to the user and viewing the shell script included in the tar does not display the minor version number. Can you try downloading the latest version and reconfirm?
