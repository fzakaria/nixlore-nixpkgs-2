From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin: NVENC ffmpeg fails when called by jellyfin but works as user
Date: Wed, 04 Dec 2024 22:14:41 +0000
Message-ID: <141298.c2518669467@nixpkgs.nixlore.dev>
In-Reply-To: <141298@nixpkgs.nixlore.dev>
References: <141298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141298#issuecomment-2518669467
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As this issue i still open, I will shamelessly bump. I have the exact same issue as the original poster. Transcoding on an NVIDIA GPU works as root and as a regular user but the `jellyfin` service does not have access. I had to completely overwrite the `systemd` service definition of `nixpkgs` to finally get it working. See below.
> I tried all the tricks posted in previous posts of this/similar issues:

PR 356535 is not related to Nvidia at all. The issue there is Intel's OpenCL implementation dropping support for earlier generations of hardware.

To be sure that it is "the exact same issue", could you post the relevant parts of logs (both the Jellyfin log, and the individual FFmpeg invocation logs)?

I just tested on my machine (24.11, Nvidia RTX 4070), `services.jellyfin.enable = true;` and literally no other configuration related to Jellyfin in Nix. I then enabled NVENC in Jellyfin's settings, including tonemapping, and it seems to work.

I did see massive CPU usage while transcoding and that initially made me think that FFmpeg is falling back to CPU software encoding, but I don't think it would silently do that? I also see a GPU power usage increase and a few hundred megs of VRAM used by `ffmpeg` in `nvidia-smi`. Not to mention that it is transcoding at several times the framerate compared to software transcoding.

Here's what Jellyfin is successfully invoking using these settings (formatted for easier reading):

FFmpeg command-line
```
/nix/store/0llgi4x4fl2i29dsf63w70l1bbjpmmfn-jellyfin-ffmpeg-7.0.2-5-bin/bin/ffmpeg
  -analyzeduration 200M
  -probesize 1G
  -f matroska
  -init_hw_device cuda=cu:0
  -filter_hw_device cu
  -i file:"/Movies/***.mkv"
  -map_metadata
  -1
  -map_chapters
  -1
  -threads 0
  -map 0:0
  -map 0:1
  -map
  -0:s
  -codec:v:0 h264_nvenc
  -preset p1
  -b:v 31762095
  -maxrate 31762095
  -bufsize 63524190
  -profile:v:0 high
  -g:v:0 72
  -keyint_min:v:0 72
  -vf "setparams=color_primaries=bt2020:color_trc=smpte2084:colorspace=bt2020nc,scale=trunc(min(max(iw\,ih*a)\,min(3840\,2080*a))/2)*2:trunc(min(max(iw/a\,ih)\,min(3840/a\,2080))/2)*2,format=yuv420p10le,hwupload=derive_device=cuda,tonemap_cuda=format=yuv420p:p=bt709:t=bt709:m=bt709:tonemap=bt2390:peak=100:desat=0"
  -codec:a:0 aac
  -ac 2
  -ab 256000
  -af "volume=2"
  -copyts
  -avoid_negative_ts disabled
  -max_muxing_queue_size 2048
  -f hls
  -max_delay 5000000
  -hls_time 3
  -hls_segment_type fmp4
  -hls_fmp4_init_filename "54c25bf20c420adc3da18cdcfdda56fc-1.mp4"
  -start_number 0
  -hls_segment_filename "/var/cache/jellyfin/transcodes/54c25bf20c420adc3da18cdcfdda56fc%d.mp4"
  -hls_playlist_type vod
  -hls_list_size 0
  -y "/var/cache/jellyfin/transcodes/54c25bf20c420adc3da18cdcfdda56fc.m3u8"
```
Note `-init_hw_device cuda=cu:0`, `-codec:v:0 h264_nvenc`, etc. This makes me believe that GPU acceleration is being used.

For completeness sake, here's my graphics settings:
```
{
  hardware.graphics = {
    enable32Bit = true;
    enable = true;
    extraPackages = with pkgs; [ vaapiVdpau libvdpau-va-gl ];
  };

  hardware.nvidia = {
    modesetting.enable = true;
    open = true;
  };
}
```
