From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OBS is missing virtual camera functionality
Date: Tue, 02 Jul 2024 16:01:04 +0000
Message-ID: <251655.c2203672198@nixpkgs.nixlore.dev>
In-Reply-To: <251655@nixpkgs.nixlore.dev>
References: <251655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251655#issuecomment-2203672198
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hum, went over my configuration again and apparently I don't actually have the audio nor video group on my user...

Also simplified my config a little so now it's just
```nix
boot = {
  extraModulePackages = with config.boot.kernelPackages; [ v4l2loopback ];
  kernelModules = [ "snd-seq" "snd-rawmidi" "v4l2loopback" ];
};
security.polkit.enable = true;
```

And the virtual camera Just Works. However this is on nixos-unstable (as of like 30min before writing this comment), so maybe there have been some fixes that didn't get backported?
