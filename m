From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pdfpc
Date: Wed, 03 May 2023 07:36:09 +0000
Message-ID: <229616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229616
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

`nix build nixpkgs#pdfpc`

### Build log
```
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j4 SHELL=/nix/store/j80wcbm6bb1nsqsgmniq43rg980p27q9-bash-5.2-p15/bin/bash
[  2%] Generating classes/action/action_mapping.c, classes/action/link_action.c, classes/action/movie.c, classes/config_file_reader.c, classes/dbus_server.c, classes/drawings/drawing.c, classes/drawings/drawing_commands.c, classes/drawings/storage.c, classes/metadata/pdf.c, classes/metadata/xml.c, classes/options.c, classes/presentation_controller.c, classes/renderer/cache.c, classes/renderer/image.c, classes/renderer/markdown.c, classes/renderer/pdf.c, classes/rest_server.c, classes/timer.c, classes/view/behaviour/base.c, classes/view/behaviour/pdf_link.c, classes/view/markdown.c, classes/view/pdf.c, classes/view/transition_manager.c, classes/view/video.c, classes/window/fullscreen.c, classes/window/overview.c, classes/window/presentation.c, classes/window/presenter.c, classes/window/qrcode.c, interfaces/controllable.c, pdfpc.c
/build/source/src/classes/drawings/drawing_commands.vala:57.46-57.59: error: `pdfpc.DrawingCommand' is not a supported generic type argument, use `?' to box value types
   57 |             this.drawing_commands = new List<DrawingCommand>();
      |                                              ^~~~~~~~~~~~~~
/build/source/src/classes/drawings/drawing_commands.vala:58.43-58.56: error: `pdfpc.DrawingCommand' is not a supported generic type argument, use `?' to box value types
   58 |             this.redo_commands = new List<DrawingCommand>();
      |                                           ^~~~~~~~~~~~~~
/build/source/src/classes/drawings/drawing_commands.vala:73.43-73.56: error: `pdfpc.DrawingCommand' is not a supported generic type argument, use `?' to box value types
   73 |             this.redo_commands = new List<DrawingCommand>(); // clear
      |                                           ^~~~~~~~~~~~~~
Compilation failed: 3 error(s), 0 warning(s)
make[2]: *** [src/CMakeFiles/pdfpc.dir/build.make:108: src/classes/action/action_mapping.c] Error 1
make[1]: *** [CMakeFiles/Makefile2:169: src/CMakeFiles/pdfpc.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```
### Additional context

none

### Notify maintainers

@pSub

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.25, NixOS, 23.05 (Stoat), 23.05.20230430.da45bf6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/store/lyaypyw1xhd1h8ianv6siqm3j1wq51cg-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229616
