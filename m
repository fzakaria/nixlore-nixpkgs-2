From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 build of NixOS appears to be broken (boots to console and then black screen; green LED flashes twice intermittently)
Date: Thu, 15 Sep 2022 19:01:23 +0000
Message-ID: <191095.c1248489169@nixpkgs.nixlore.dev>
In-Reply-To: <191095@nixpkgs.nixlore.dev>
References: <191095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191095#issuecomment-1248489169
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as i can tell, yes.
There are some settings in the config.txt that may help, but have not done extensive testing yet.

Some settings from the default config file that look relevant but are commented by default:
```
config_hdmi_boost=4
```
```
hdmi_safe=1
```
```
hdmi_group=1
hdmi_mode=1
```

I would be surprised if forcing the resolution down didn't make it work, not sure if that matters for people running CLI-only, thus:
```
framebuffer_width=1280
framebuffer_height=720
```
