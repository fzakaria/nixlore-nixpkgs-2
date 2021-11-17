From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpd: 0.23.2 -> 0.23.4
Date: Wed, 17 Nov 2021 20:25:40 +0000
Message-ID: <146412.r809101890@nixpkgs.nixlore.dev>
In-Reply-To: <146412@nixpkgs.nixlore.dev>
References: <146412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146412#pullrequestreview-809101890
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built on NixOS and darwin.

I discovered that `mpd` refuses to bulid on darwin because of pipewire. Adding it to the platform blacklist fixes that. Would you be open to apply this?
```diff
diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
index 95ac59cec2b..0f78ce65d0d 100644
--- a/pkgs/servers/mpd/default.nix
+++ b/pkgs/servers/mpd/default.nix
@@ -98,7 +98,7 @@ let
       # using libmad to decode mp3 files on darwin is causing a segfault -- there
       # is probably a solution, but I'm disabling it for now
       platformMask = lib.optionals stdenv.isDarwin [ "mad" "pulse" "jack" "nfs" "smbclient" ]
-                  ++ lib.optionals (!stdenv.isLinux) [ "alsa" "io_uring" "systemd" "syslog" ];
+                  ++ lib.optionals (!stdenv.isLinux) [ "alsa" "pipewire" "io_uring" "systemd" "syslog" ];

       knownFeatures = builtins.attrNames featureDependencies ++ builtins.attrNames nativeFeatureDependencies;
       platformFeatures = lib.subtractLists platformMask knownFeatures;
```

Reviewed-by: tobim <tobim@users.noreply.github.com>
