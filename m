From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BespokeSynth and Carla's VST: crash when loading some LV2 plugins
Date: Thu, 28 Oct 2021 15:16:42 +0000
Message-ID: <143402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143402
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On latest unstable, when trying to open the GUI of the some plugins (e.g. the Calf Reverb plugin) from inside Carla's VST's plugin, itself inside BespokeSynth, it crashes with an error:

```
Failed to load Gtk, reason:
libgtk-x11-2.0.so.0: cannot open shared object file: No such file or directory
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install (tested on nixos, instructions must be adapted otherwise) BespokeSynth, carla and calf
2. Run BespokeSynth. In the settings > vst search dir, add the folder `/var/run/current-system/sw/lib/vst`
3. Vst plugins > Reload plugins
4. Add a Carla patchbay plugin.
5. Click on "open": carla appears on screen
6. "Add plugin"
7. Select Calf Reverb (you may also need first to configure Carla, Settings > Plugin Path > LV2 > add `/var/run/current-system/sw/lib/lv2` and restart). You should have in the patchbay:
![image](https://user-images.githubusercontent.com/2164118/139285139-b1e9a654-a26e-4c93-b6eb-5022d5b7f748.png)
8. Click on "Gui". Everything crashes with the error `Failed to load Gtk libgtk-x11-2.0.so.0: cannot open shared object file: No such file or directory`

One dirty trick may be to add gtk on BespokeSynth, but then I guess if plugins need other libraries it will fail. 

### Notify maintainers

@astro @minijackson

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143402
