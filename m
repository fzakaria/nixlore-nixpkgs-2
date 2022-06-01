From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some gtk3 programs crash when using file picker component when on plasma desktop
Date: Wed, 01 Jun 2022 20:49:33 +0000
Message-ID: <149812.c1144120746@nixpkgs.nixlore.dev>
In-Reply-To: <149812@nixpkgs.nixlore.dev>
References: <149812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149812#issuecomment-1144120746
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After upgrading to 22.05 the bug is still there. After pressing “add files” in Audacious this printed to the log and the app crashes:

> (.audacious-wrapped:10657): GLib-GIO-ERROR **: 23:47:29.112: No GSettings schemas are installed on the system  
> Trace/breakpoint trap (core dumped)

For instance Carla also crashes when I press anything that invokes file picker:

``` console
$ nix-shell -p carla --run carla
Carla 2.4.3 started, status:
  Python version: 3.9.12
  Qt version:     5.15.3
  PyQt version:   5.15.4
  Binary dir:     /nix/store/hsb2j6s5rdk9gg7bq0ipikh6j69p0di7-carla-2.4.3/lib/carla
  Resources dir:  /nix/store/hsb2j6s5rdk9gg7bq0ipikh6j69p0di7-carla-2.4.3/share/carla/resources
Frontend pixel ratio is 1.0
libjack.so.0 loaded successfully!
[carla] No device set, using 2 inputs and 2 outputs
/tmp/nix-shell-12924-0/rc: line 3: 14969 Trace/breakpoint trap   (core dumped) carla
```
