From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bottles: fix gstreamer for 32 bit
Date: Mon, 16 Jan 2023 13:01:26 +0000
Message-ID: <207687.c1384022083@nixpkgs.nixlore.dev>
In-Reply-To: <207687@nixpkgs.nixlore.dev>
References: <207687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207687#issuecomment-1384022083
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Investigating a bit, I noticed something weird. It's about this error:
```
ALSA lib conf.c:4098:(config_file_open) cannot access file /etc/alsa/conf.d/10-speexrate.conf
ALSA lib conf.c:4018:(snd_config_hooks_call) function snd_config_hook_load returned error: No such file or directory
ALSA lib conf.c:4625:(snd_config_update_r) hooks failed, removing configuration
```

If I explore the files from Bottles itself, `/etc/alsa/conf.d/10-speexrate.conf` is a file that exists.
But if I explore the files from Wine (inside Bottles), then the file doesn't exist anymore.

I have no idea why is that (could it be the fact that it's a symbolic link?).

![image](https://user-images.githubusercontent.com/40663462/212683047-8e3b7de4-bd4e-4e0c-8032-611be023b094.png)

EDIT: Nevermind, I forced it to find the file with a hacky workaround. This error now doesn't appear, the audio still doesn't work.
