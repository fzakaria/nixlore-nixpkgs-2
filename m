From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.freon: fix patch for v48, simplify
Date: Thu, 02 Jun 2022 19:45:09 +0000
Message-ID: <175988.rc888355670@nixpkgs.nixlore.dev>
In-Reply-To: <175988.patch.c0e56baaba89@nixpkgs.nixlore.dev>
References: <175988@nixpkgs.nixlore.dev> <175988.patch.c0e56baaba89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175988#discussion_r888355670
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/freon_at_UshakovVasilii_Github.yahoo.com.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/freon_at_UshakovVasilii_Github.yahoo.com.patch
> @@ -80,6 +80,6 @@ index 03d469b..6057a3b 100644
>   function getSmartData (argv){
>  -    const smartctl = GLib.find_program_in_path('smartctl')
>  +    const smartctl = GLib.find_program_in_path('@smartmontools@/bin/smartctl')

While at it, it could be simplified to:

```suggestion
+    const smartctl = '@smartmontools@/bin/smartctl'
```
