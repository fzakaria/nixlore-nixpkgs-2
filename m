From: "0xB10C" <0xB10C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: init at 1.6.4
Date: Sat, 21 May 2022 11:00:03 +0000
Message-ID: <167727.rc878682323@nixpkgs.nixlore.dev>
In-Reply-To: <167727.patch.4c5591606cf0@nixpkgs.nixlore.dev>
References: <167727@nixpkgs.nixlore.dev> <167727.patch.4c5591606cf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167727#discussion_r878682323
X-GitHub-Login: 0xB10C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/sparrow/default.nix b/pkgs/applications/blockchains/sparrow/default.nix
> @@ -0,0 +1,232 @@
> [...]
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "Sparrow";
> +      exec = pname;
> +      icon = pname;
> +      desktopName = "Sparrow Bitcoin Wallet";
> +      genericName = "Bitcoin Wallet";
> +      categories = [ "Office" "Finance" ];

This fails for me.

```
building '/nix/store/i4abinzh1sdpk0yxj9q5ijmsrw0c0lxn-Sparrow.desktop.drv'...
building '/nix/store/g7viam47w8zkyy73ga406pib2q2hfpiq-dbus-catalog.xml.drv'...
Running desktop-file validation
/nix/store/jcjsmg8d7rj64lv7bnz0gnrl43pvx9qq-Sparrow.desktop/share/applications/Sparrow.desktop: error: value "Office Finance" for key "Categories" in group "Desktop Entry" contains an unregistered value "Office Finance"; values extending the format should start with "X-"
/nix/store/jcjsmg8d7rj64lv7bnz0gnrl43pvx9qq-Sparrow.desktop/share/applications/Sparrow.desktop: hint: value "Office Finance" for key "Categories" in group "Desktop Entry" does not contain a registered main category; application might only show up in a "catch-all" section of the application menu
builder for '/nix/store/i4abinzh1sdpk0yxj9q5ijmsrw0c0lxn-Sparrow.desktop.drv' failed with exit code 1
```

I guess this could be just:
```suggestion
      categories = ["Finance" ];
```
 [`Finance` seems to belong to `Office`](https://specifications.freedesktop.org/menu-spec/latest/apas02.html)
