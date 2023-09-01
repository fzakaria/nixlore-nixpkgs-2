From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wlroots: move to aliases.nix
Date: Fri, 01 Sep 2023 17:15:01 +0000
Message-ID: <252816.rc1313308468@nixpkgs.nixlore.dev>
In-Reply-To: <252816.patch.fd11fe9e7c09@nixpkgs.nixlore.dev>
References: <252816@nixpkgs.nixlore.dev> <252816.patch.fd11fe9e7c09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252816#discussion_r1313308468
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1860,6 +1860,7 @@ mapAliases ({
>    winusb = throw "'winusb' has been renamed to/replaced by 'woeusb'"; # Converted to throw 2022-02-22
>    wireguard = throw "'wireguard' has been renamed to/replaced by 'wireguard-tools'"; # Converted to throw 2022-02-22
>    wlroots_0_14 = throw "'wlroots_0_14' has been removed in favor of newer versions"; # Added 2023-07-29
> +  wlroots = wlroots_0_16; # Added 2023-09-02, wlroots is unstable, we must keep depending on 'wlroots_0_*', convert to package after a stable(1.x) release

```suggestion
  wlroots = wlroots_0_16; # wlroots is unstable, we must keep depending on 'wlroots_0_*', convert to package after a stable(1.x) release
```

otherwise the script will convert it to a throw
