From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot coerce a list to a string when setting services.openvpn.servers.<name>.updateResolvConf = true;
Date: Tue, 08 Sep 2020 10:03:32 +0000
Message-ID: <97360.c688763660@nixpkgs.nixlore.dev>
In-Reply-To: <97360@nixpkgs.nixlore.dev>
References: <97360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97360#issuecomment-688763660
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the same on my system and it looks to be related to #91092. The following diff fixes the evaluation for me:

```diff
diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
index dcd7e9e5fa4..650f9c84ac7 100644
--- a/nixos/modules/services/networking/openvpn.nix
+++ b/nixos/modules/services/networking/openvpn.nix
@@ -11,7 +11,7 @@ let
   makeOpenVPNJob = cfg: name:
     let

-      path = (getAttr "openvpn-${name}" config.systemd.services).path;
+      path = makeBinPath (getAttr "openvpn-${name}" config.systemd.services).path;

       upScript = ''
         #! /bin/sh
```

/cc @dasJ
