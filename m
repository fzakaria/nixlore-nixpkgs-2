From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epiphany: cant play videos
Date: Wed, 15 Mar 2023 03:48:23 +0000
Message-ID: <221102.c1469275305@nixpkgs.nixlore.dev>
In-Reply-To: <221102@nixpkgs.nixlore.dev>
References: <221102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221102#issuecomment-1469275305
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having issues with my VPN setup right now and cannot properly test :upside_down_face:. Some of the things I can think of:

- Try the [Flathub](https://flatpak.org/setup/NixOS) epiphany
- Check the environment variables `env | grep GST`
- Get some logs using `GST_DEBUG="3,webkit*:6" GST_DEBUG_FILE="$HOME/gst.log" GST_DEBUG_NO_COLOR=1 WEBKIT_FORCE_SANDBOX=0 LANG=en_US.UTF-8 epiphany "https://insert-your-youtube-link-here.com"`, and look for errors in `$HOME/gst.log`
- In a `nix-shell -p gst_all_1.gst-libav -p gst_all_1.gst-plugins-bad -p gst_all_1.gst-plugins-base -p gst_all_1.gstreamer -p gst_all_1.gst-plugins-good -p gst_all_1.gst-plugins-ugly` shell try to [play the test videos](https://test-videos.co.uk/) with `gst-play-1.0 --videosink glimagesink /path/to/video`.
