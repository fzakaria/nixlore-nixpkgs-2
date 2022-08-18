From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot: 3.4.4 -> 3.5
Date: Thu, 18 Aug 2022 15:22:02 +0000
Message-ID: <186692.c1219626551@nixpkgs.nixlore.dev>
In-Reply-To: <186692@nixpkgs.nixlore.dev>
References: <186692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186692#issuecomment-1219626551
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we look closer at the error that was thrown by Godot, it would imply that it looks for `alsa-plugins` from the environment, which is an impurity that needs to be fixed.

```
ALSA lib pcm.c:2655:(snd_pcm_open_conf) Either /nix/store/mdgpj79x2j8hmdlzpiby6g9dw631h7r4-alsa-plugins-1.2.7.1/lib/alsa-lib/libasound_module_pcm_pulse.so cannot be opened or _snd_pcm_pulse_open was not defined inside
```

Since your PR is based on alsa-plugins 1.2.6, yet this error was thrown on my system, it implies that Godot found it based on the environment. Tricky.
