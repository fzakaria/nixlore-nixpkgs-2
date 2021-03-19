From: "mbrgm" <mbrgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appdaemon: fix astral dependency
Date: Fri, 19 Mar 2021 09:30:38 +0000
Message-ID: <116777.rc597526407@nixpkgs.nixlore.dev>
In-Reply-To: <116777.rc597284308@nixpkgs.nixlore.dev>
References: <116777@nixpkgs.nixlore.dev> <116777.rc597284308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116777#discussion_r597526407
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/appdaemon.nix b/pkgs/servers/home-assistant/appdaemon.nix
> @@ -6,6 +6,14 @@
>  let
>    python = python3.override {
>      packageOverrides = self: super: {
> +      astral = super.astral.overridePythonAttrs (oldAttrs: rec {

There is no upstream issue. The derivation introduces the regression by unpinning the astral package version. See the commit message for detailed information. Here's a traceback of the symptom:

```
Mar 17 00:38:00 nixos appdaemon[9134]: Traceback (most recent call last):
Mar 17 00:38:00 nixos appdaemon[9134]:   File "/nix/store/la71x6y3npq1fzrvkv2f7kb481c2yls4-appdaemon-4.0.5/lib/python3.8/site-packages/appdaemon/__main__.py", line 117,>
Mar 17 00:38:00 nixos appdaemon[9134]:     self.AD = ad.AppDaemon(self.logging, loop, **appdaemon)
Mar 17 00:38:00 nixos appdaemon[9134]:   File "/nix/store/la71x6y3npq1fzrvkv2f7kb481c2yls4-appdaemon-4.0.5/lib/python3.8/site-packages/appdaemon/appdaemon.py", line 187>
Mar 17 00:38:00 nixos appdaemon[9134]:     self.sched = scheduler.Scheduler(self)
Mar 17 00:38:00 nixos appdaemon[9134]:   File "/nix/store/la71x6y3npq1fzrvkv2f7kb481c2yls4-appdaemon-4.0.5/lib/python3.8/site-packages/appdaemon/scheduler.py", line 62,>
Mar 17 00:38:00 nixos appdaemon[9134]:     self.init_sun()
Mar 17 00:38:00 nixos appdaemon[9134]:   File "/nix/store/la71x6y3npq1fzrvkv2f7kb481c2yls4-appdaemon-4.0.5/lib/python3.8/site-packages/appdaemon/scheduler.py", line 220>
Mar 17 00:38:00 nixos appdaemon[9134]:     self.location = astral.Location(("", "", latitude, longitude, self.AD.tz.zone, elevation))
Mar 17 00:38:00 nixos appdaemon[9134]: AttributeError: module 'astral' has no attribute 'Location'
```
