From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome: let nautilus show audio/video properties
Date: Thu, 01 Dec 2022 14:23:35 +0000
Message-ID: <198617.c1333844000@nixpkgs.nixlore.dev>
In-Reply-To: <198617@nixpkgs.nixlore.dev>
References: <198617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198617#issuecomment-1333844000
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another data point, running `pulseaudio` manually worked:

```
$ echo $GST_PLUGIN_SYSTEM_PATH_1_0 
/nix/store/blqpkrzcqmks5q05my9akm7395afgpmj-gst-libav-1.20.3/lib/gstreamer-1.0:/nix/store/zdfnrn3qd7hq1mjiyhglq2ryi8v49k5g-gst-plugins-bad-1.20.3/lib/gstreamer-1.0:/nix/store/p1m6hc6zwr8p7c1zhy6yhwsxkz9z71iz-gst-plugins-base-1.20.3/lib/gstreamer-1.0:/nix/store/mhxw7hklkdyv915rrp36bk9i35zcxh5j-gst-plugins-good-1.20.3/lib/gstreamer-1.0:/nix/store/5jrzmz73yr9w79wgn6gzxh6kcanazj4z-gst-plugins-ugly-1.20.3/lib/gstreamer-1.0

$ pulseaudio -k; sleep 1 && pulseaudio --daemonize=no
[...no aptX failure...]
```
