From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wezterm fails to boot
Date: Sun, 24 Apr 2022 19:51:14 +0000
Message-ID: <169998.c1107906983@nixpkgs.nixlore.dev>
In-Reply-To: <169998@nixpkgs.nixlore.dev>
References: <169998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169998#issuecomment-1107906983
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my laptop, I get the same problem, but it appears to be fixed by setting a MESA-related environment variable.
```
[mcgibbon@xps13:~/projects/nixpkgs]$ MESA_LOADER_DRIVER_OVERRIDE=i965 ./result/bin/wezterm-gui
15:50:18.806  INFO   wezterm_mux_server_impl::local > setting up /run/user/1000/wezterm/gui-sock-33979
glium has triggered an OpenGL error during initialization. Please report this error: https://github.com/glium/glium/issues
15:50:18.900  INFO   wezterm_gui::termwindow        > OpenGL initialized! Mesa DRI Intel(R) UHD Graphics 620 (WHL GT2) 3.0 Mesa 21.2.6 is_context_loss_possible=false wezterm version: 20220408-101518-b908e2dd
```
