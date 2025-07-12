From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Sat, 12 Jul 2025 08:14:45 +0000
Message-ID: <225743.c3064926044@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3064926044
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CyberT3C With your suggestion I managed to have the camera kind-of-work (but not enough yet):
- The camera is detected in pipewire (I use qpwgraph to visualize it)
- but I have to disable the ~20 v4l2 devices to keep only the libcamera one
- With that change I managed to get a camera working with a dedicated software ("snapshot"), which is using pipewire
- But firefox doesn’t seem to connect to pipewire at all (in spite of `media.webrtc.camera.allow-pipewire` in about:config being set to true), and same for chromium (I didn’t insist too long on that one since I’m not using it usually)

It seems like the issue is on firefox (installed via home-manager `programs.firefox.enable = true`) side but I don’t know what I did wrong here
