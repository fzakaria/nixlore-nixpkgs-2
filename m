From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bluetooth: add support for disabling plugins
Date: Wed, 17 Feb 2021 04:53:40 +0000
Message-ID: <112493.c780297615@nixpkgs.nixlore.dev>
In-Reply-To: <112493@nixpkgs.nixlore.dev>
References: <112493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112493#issuecomment-780297615
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would believe there is an error introduced here and would need something like:
```diff
diff --git a/nixos/modules/services/hardware/bluetooth.nix b/nixos/modules/services/hardware/bluetooth.nix
index 02c03136f3a..da36ae68b3f 100644
--- a/nixos/modules/services/hardware/bluetooth.nix
+++ b/nixos/modules/services/hardware/bluetooth.nix
@@ -113,7 +113,7 @@ in
           aliases = [ "dbus-org.bluez.service" ];
           serviceConfig.ExecStart = [
             ""
-            "${package}/libexec/bluetooth/bluetoothd ${escapeShellArgs " " args}"
+            "${package}/libexec/bluetooth/bluetoothd ${escapeShellArgs args}"
           ];
           # restarting can leave people without a mouse/keyboard
           unitConfig.X-RestartIfChanged = false;
```

Otherwise I get errors like:
```
race: while evaluating 'concatMapStringsSep'
at: (110:5) in file: /home/baloo/dev/nixpkgs/lib/strings.nix

   109|     # List of input strings
   110|     list: concatStringsSep sep (map f list);
      |     ^
   111|

trace: from call site
at: (116:56) in file: /home/baloo/dev/nixpkgs/nixos/modules/services/hardware/bluetooth.nix

   115|             ""
   116|             "${package}/libexec/bluetooth/bluetoothd ${escapeShellArgs " " args}"
      |                                                        ^
   117|           ];

trace: while evaluating 'toOption'
```

but I'm not sure about my patch, I'd prefer to leave that up to you @peterhoeg
