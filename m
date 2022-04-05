From: "LutzCle" <LutzCle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoom-us: 5.9.6.2225 -> 5.10.0.2450
Date: Tue, 05 Apr 2022 22:13:35 +0000
Message-ID: <166085.c1089430627@nixpkgs.nixlore.dev>
In-Reply-To: <166085@nixpkgs.nixlore.dev>
References: <166085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166085#issuecomment-1089430627
X-GitHub-Login: LutzCle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill Thanks!

@doronbehar I can confirm that zoom launches now with dtzWill's patch and both glibc 2.33 and 2.34 (staging).

However, I couldn't test any calls. Single sign on and starting meetings from the browser don't work with v5.10.0 (tested with Chromium and Firefox). I checked the log file, but all it shows is the hand-off from one zoom process to another:

```sh
...
Zoom is running, send message to it: -wrapped zoommtg://my-employer.zoom.us/sso?token=Y...
Exit zoom as another zoom instance is running!
ATTENTION: default value of option mesa_glthread overridden by environment.
No PulseAudio daemon running, or not running as session daemon.
zoom exited normally, exit code is 0 .
ZoomLauncher exit.
...
```

Can either of you reproduce this?
