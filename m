From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pure Data crashes when attempting to connect to Jack via Pipewire
Date: Thu, 08 Apr 2021 17:53:44 +0000
Message-ID: <118835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118835
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Pure Data crashes with "buffer overflow detected" and signal 6 when selecting the "jack" audio backend while using pipewire.

---

**To Reproduce**

1. Enable pipewire like so:

   ```nix
   services.pipewire = {
     enable = true;
     alsa = {
       enable = true;
       support32Bit = true;
     };
     jack.enable = true;
     pulse.enable = true;
   };
   hardware.pulseaudio.enable = false;
   ```

2. Install `puredata` from nixpkgs as you wish.
3. Run `pd` to open Pure Data.
4. Select `Media > jack` to enable the jack audio engine.
5. Pure Data will immediately crash with:

   ```
   priority 8 scheduling failed.
   *** buffer overflow detected ***: terminated
   Pd: signal 6
   ```

---

**Expected behavior**

Pure Data doesn't crash when selecting jack.

In reality, my expectations are quite low considering how new pipewire is and how finicky pure data can be! Mostly I'm just posting this to see if anyone else has managed a workaround or if I can help to debug this further :smile: 

---

**Additional context**

```
$ pipewire --version
pipewire
Compiled with libpipewire 0.3.24
Linked with libpipewire 0.3.24
```

I just noticed that the pipewire package was just bumped to 0.3.25 today, but I haven't had a chance to try it just yet.

Currently packaged pure data version is 0.50.2 judging by the "About Pd" page in the GUI.

Both Ardour and Carla seem to be working nicely with Jack via Pipewire without any tweaking, so I'm thinking this must be some quirk specific to how Pure Data connects to Jack :thinking: 

Here is the output if I run `pd -d 5` (the highest debug level):

```
[mindtree@mindtree:~/programming/nix/mindtree-home]$ pd -d 5
pdtk_watchdog
set ::tmp_path {}
lappend ::tmp_path {/home/mindtree/pd/externals}
set ::sys_searchpath $::tmp_path
set ::tmp_path {}
set ::sys_temppath $::tmp_path
set ::tmp_path {}
lappend ::tmp_path {/home/mindtree/.local/lib/pd/extra/}
lappend ::tmp_path {/home/mindtree/pd-externals}
lappend ::tmp_path {/usr/local/lib/pd-externals}
lappend ::tmp_path {/home/mindtree/.nix-profile/lib/pd/extra}
set ::sys_staticpath $::tmp_path
set ::startup_flags {}
set ::startup_libraries {}
pdtk_pd_startup 0 50 2 {} { {ALSA 1} {jack 5} } {} {DejaVu Sans Mono} bold
set pd_whichapi 1
set zoom_open 0
::deken::set_platform Linux amd64 64 32
::pdwindow::post {priority 6 scheduling failed; running at normal priority
}
set pd_whichmidiapi 1
priority 8 scheduling failed.
*** buffer overflow detected ***: terminated
Pd: signal 6
```

Unfortunately most of the output is just the tracing of the startup process, and there's no new output when clicking "jack" which causes the crash (that part starts from "priority 8 scheduling failed").

If I monitor the "Messages" log in `qjackctl`, I can see there is a "JACK connection graph change" event when selecting "jack" in Pure Data, however I don't observe any change when watching the jack connection graph window.

When running and watching `pw-mon` the following occurs when selecting "jack" in Pure Data:

```
added:                                                                         
        id: 86                         
        permissions: rwxm                                                      
        type: PipeWire:Interface:Client (version 3)
        properties:                 
                pipewire.protocol = "protocol-native"
                pipewire.sec.pid = "20247"                
                pipewire.sec.uid = "1000"           
                pipewire.sec.gid = "100"        
                pipewire.sec.label = "kernel"        
                module.id = "2"                                                
                object.id = "86"                                               
                loop.cancel = "true"   
                client.name = "pure_data"            
                client.api = "jack"                                            
                config.name = "jack.conf"
                log.level = "0"
                context.spa-libs = "{support.* = "support/libspa-support"}"
                jack.properties = "{}"                                         
                clock.power-of-two-quantum = "true"
                default.clock.rate = "48000"
                default.clock.quantum = "1024"
                default.clock.min-quantum = "32"
                default.clock.max-quantum = "8192"
                default.video.width = "640"
                default.video.height = "480"
                default.video.rate.num = "25"
                default.video.rate.denom = "1"
                link.max-buffers = "64"
                mem.warn-mlock = "false"      
                mem.allow-mlock = "true"
                cpu.max-align = "64"                                           
                application.name = ".pd-wrapped"
                application.process.binary = ".pd-wrapped"
                application.language = "en_US.UTF-8"
                application.process.id = "20247"
                application.process.user = "mindtree"
                application.process.host = "mindtree"
                window.x11.display = ":0"
                core.version = "0.3.24"
                core.name = "pipewire-mindtree-20247"
                pipewire.access = "unrestricted"
added:
        id: 83
        permissions: rwxm
        type: PipeWire:Interface:Node (version 3)
        params:
        input ports: 0/1024
        output ports: 0/1024
        state: "suspended"
        properties:
                loop.cancel = "true"
                client.name = "pure_data"
                client.api = "jack"
                config.name = "jack.conf"
                node.name = "pure_data"
                node.description = "pure_data"
                media.type = "Audio"
                media.category = "Duplex"
                media.role = "DSP"
                node.always-process = "true"
                client.id = "86"
                object.id = "83"
removed:
        id: 83
removed:
        id: 86
``` 

I'm not yet familiar enough with pipewire to spot anything of concern in these add client and add node events, but perhaps someone else will spot something.

Related to #102547.

---

**Notify maintainers**

cc @cillianderoiste (`puredata` maintainer), @jansol (`pipewire` maintainer)

**Metadata**

```
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.18, NixOS, 21.05pre279456.04a2b269d89 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.05pre279456.04a2b269d89"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118835
