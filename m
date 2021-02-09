From: "underscore-j" <underscore-j@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Tue, 09 Feb 2021 14:32:11 +0000
Message-ID: <102547.c775982475@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-775982475
X-GitHub-Login: underscore-j
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to try this, so I cherrypicked the commits onto nixos-unstable.
However, no inputs or outputs were detected in pavucontrol.

Here is the configuration I tried:
```
 security.rtkit.enable = true;
 services.pipewire = {
   enable = true;
   pulse.enable = true;
   alsa.enable = true;
   alsa.support32Bit = true;
 };
 services.pipewire.pwms = {
   enable = true;
   config = {
     modules = "with-pulseaudio";
   };
 };
```

What am I missing?
