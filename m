From: "hufman" <hufman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy: restart on config changes
Date: Mon, 11 Dec 2023 05:52:22 +0000
Message-ID: <206267.c1849370763@nixpkgs.nixlore.dev>
In-Reply-To: <206267@nixpkgs.nixlore.dev>
References: <206267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206267#issuecomment-1849370763
X-GitHub-Login: hufman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The contribution guide suggested I review an open PR, so I'm looking at this one!
For some reason, it doesn't seem to restart my user service installation of mopidy, but maybe I'm not doing it right. How are you testing it? `home-manager switch -I nixpkgs=/build_tmp/nixpkgs` isn't triggering it for me.
Otherwise, would it be possible to add the cfg.extensionPackages to the restartTriggers?
```patch
--- a/nixos/modules/services/audio/mopidy.nix
+++ b/nixos/modules/services/audio/mopidy.nix
@@ -81,7 +81,7 @@ in {
         wantedBy = [ "multi-user.target" ];
         after = [ "network.target" "sound.target" ];
         description = "mopidy music player daemon";
-        restartTriggers = allConfigs;
+        restartTriggers = allConfigs ++ [cfg.extensionPackages];
         serviceConfig = {
           ExecStart = "${mopidyEnv}/bin/mopidy --config ${concatStringsSep ":" allConfigs}";
           User = "mopidy";
```
