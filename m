From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davinci-resolve: 17.4.3 -> 18.1.4
Date: Fri, 30 Jun 2023 02:23:42 +0000
Message-ID: <240549.c1614024962@nixpkgs.nixlore.dev>
In-Reply-To: <240549@nixpkgs.nixlore.dev>
References: <240549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240549#issuecomment-1614024962
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a notice for anyone who might want to try testing: MP4s do not work on DR Linux free version https://wiki.archlinux.org/title/DaVinci_Resolve#Mp4_clips_are_not_working

needs to convert to MOV as usual for working with video files

```
ffmpeg -i input.mp4 -c:v dnxhd -profile:v dnxhr_hq -pix_fmt yuv422p -c:a pcm_s16le -f mov output.mov
```

and if using pipewire, needs to enable alsa for audio to work e.g.

```nix
{
  services.pipewire = {
    enable = true;

    alsa = {
      enable = true;
      support32Bit = true;
    };
   
    pulse.enable = true;

    wireplumber.enable = true;
  };
}
```

then

```
systemctl --user restart pipewire pipewire-pulse wireplumber
```

restart davinci-resolve, and audio should work
