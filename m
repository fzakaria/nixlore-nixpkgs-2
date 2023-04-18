From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 112.0+ crashes on Wayland with scaling
Date: Tue, 18 Apr 2023 21:49:50 +0000
Message-ID: <226539.c1513833650@nixpkgs.nixlore.dev>
In-Reply-To: <226539@nixpkgs.nixlore.dev>
References: <226539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226539#issuecomment-1513833650
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this bug as well and did some debugging with `MOZ_LOG` before I thought to check the issue tracker.

The final lines of the log before a crash were:
> 2023-04-18 20:51:26.548518 UTC - [Parent 77578: Main Thread]: D/WidgetWayland moz_container_wayland_surface_create_locked [7fe696fd3800]
> 2023-04-18 20:51:26.548533 UTC - [Parent 77578: Main Thread]: D/WidgetWayland     gtk wl_surface 7fe6781c09c0 ID 82
> 2023-04-18 20:51:26.548543 UTC - [Parent 77578: Main Thread]: D/WidgetWayland     created frame callback ID 83
> 2023-04-18 20:51:26.548555 UTC - [Parent 77578: Main Thread]: D/WidgetWayland     created surface 7fe679cfcbf0 ID 116
> 2023-04-18 20:51:26.548561 UTC - [Parent 77578: Main Thread]: D/WidgetWayland moz_container_wayland_invalidate [7fe696fd3800]
> 2023-04-18 20:51:26.559782 UTC - [Parent 77578: Main Thread]: D/WidgetWayland moz_container_wayland_frame_callback_handler [7fe696fd3800] frame_callback_handler 7fe67b82e790 ready_to_draw 0 (set to true) initial_draw callback 2
> 2023-04-18 20:51:26.560097 UTC - [Parent 77578: Renderer]: D/WidgetWayland WindowSurfaceWaylandMB::Lock [7fe696fd3800] [0,0] -> [1173 x 128] rects 1
> 2023-04-18 20:51:26.560107 UTC - [Parent 77578: Renderer]: D/WidgetWayland   new window size [1173 x 128]
> 2023-04-18 20:51:26.560183 UTC - [Parent 77578: Renderer]: D/WidgetWayland WaylandBufferSHM Created [7fe679c8a510] WaylandDisplay [7fe6b6a44d80]
> 2023-04-18 20:51:26.560728 UTC - [Parent 77578: Renderer]: D/WidgetWayland WindowSurfaceWaylandMB::Commit [7fe696fd3800] damage rect [0, 0] -> [1173 x 128] Window [1173 x 128]
> 2023-04-18 20:51:26.560735 UTC - [Parent 77578: Renderer]: D/WidgetWayland WaylandBuffer::AttachAndCommit [7fe679c8a510] wl_surface 7fe679cfcbf0 ID 116 wl_buffer 7fe679c8a920 ID 83
> 2023-04-18 20:51:26.650421 UTC - [Parent 77578: Renderer]: D/WidgetWayland WindowSurfaceWaylandMB::Lock [7fe696fd3800] [0,0] -> [1173 x 128] rects 1
> 2023-04-18 20:51:26.650692 UTC - [Parent 77578: Renderer]: D/WidgetWayland WaylandBufferSHM Created [7fe67b82ed30] WaylandDisplay [7fe6b6a44d80]
> 2023-04-18 20:51:26.651141 UTC - [Parent 77578: Renderer]: D/WidgetWayland WindowSurfaceWaylandMB::Commit [7fe696fd3800] damage rect [0, 0] -> [1173 x 128] Window [1173 x 128]
> 2023-04-18 20:51:26.651156 UTC - [Parent 77578: Renderer]: D/WidgetWayland WaylandBuffer::AttachAndCommit [7fe67b82ed30] wl_surface 7fe679cfcbf0 ID 116 wl_buffer 7fe67b91f600 ID 117
> 2023-04-18 20:51:26.651159 UTC - [Parent 77578: Renderer]: D/WidgetWayland WindowSurfaceWaylandMB::Commit [7fe696fd3800] flush failed

Which backs up the crash report that it is trying to create a surface with an invalid resolution.
