From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: headless virtualbox option causes nixos-rebuild failure
Date: Thu, 31 Mar 2022 13:51:38 +0000
Message-ID: <157157.c1084606654@nixpkgs.nixlore.dev>
In-Reply-To: <157157@nixpkgs.nixlore.dev>
References: <157157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157157#issuecomment-1084606654
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After applying the patch
```diff
--- a/nixos/modules/virtualisation/virtualbox-host.nix
+++ b/nixos/modules/virtualisation/virtualbox-host.nix
@@ -110,9 +110,7 @@ in
       "VBoxNetAdpCtl"
       "VBoxNetDHCP"
       "VBoxNetNAT"
-      "VBoxSDL"
       "VBoxVolInfo"
-      "VirtualBoxVM"
     ]));
 
     users.groups.vboxusers.gid = config.ids.gids.vboxusers;
```
it seems to build fine.
I didn't actually run virtualbox yet, since I'm only using it for a BOINC project but haven't received any work units actually using virtualbox yet.
Can you test it please? If that works, I can make a PR that conditionally removes these two lines.
