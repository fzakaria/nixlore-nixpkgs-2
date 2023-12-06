From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darktile: 0.0.10 -> 0.0.11
Date: Wed, 06 Dec 2023 08:53:05 +0000
Message-ID: <259867.r1767010733@nixpkgs.nixlore.dev>
In-Reply-To: <259867@nixpkgs.nixlore.dev>
References: <259867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259867#pullrequestreview-1767010733
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

works on x86_64-linux

but on aarch64-linux I get

```
./result/bin/darktile 
GLFW: An uncaught error has occurred: APIUnavailable: GLX: No GLXFBConfigs returned
                                                                                   GLFW: Please report this bug in the Go package immediately.
                                                                                                                                              GLFW: An invalid error was not accepted by the caller: FormatUnavailable: GLX: Failed to find a suitable GLXFBConfig
                                             GLFW: Please report this bug in the Go package immediately.
                                                                                                        panic: FormatUnavailable: GLX: Failed to find a suitable GLXFBConfig

                                                                                                                                                                            goroutine 1 [running, locked to thread]:
                                                                                                                                                                                                                    github.com/go-gl/glfw/v3.3/glfw.acceptError({0x40002c9830, 0x2, 0x40002c9828?})
                                                                              	github.com/go-gl/glfw/v3.3/glfw@v0.0.0-20210727001814-0db043d8d5be/error.go:178 +0x1d8
                                                                                                                                                                      github.com/go-gl/glfw/v3.3/glfw.CreateWindow(0x4000000001?, 0x4ae490?, {0x0?, 0x105a900?}, 0x0, 0x0)
                                                     	github.com/go-gl/glfw/v3.3/glfw@v0.0.0-20210727001814-0db043d8d5be/window.go:350 +0x144
                                                                                                                                               github.com/hajimehoshi/ebiten/v2/internal/glfw.CreateWindow(0x9?, 0x40002c98e8?, {0x0?, 0x688d08?}, 0x0?, 0x0?)
                                         	github.com/hajimehoshi/ebiten/v2@v2.2.0-alpha.11.0.20210724070913-1706d9436a78/internal/glfw/glfw_notwindows.go:257 +0x48
                                                                                                                                                                         github.com/hajimehoshi/ebiten/v2/internal/uidriver/glfw.(*UserInterface).createWindow(0xb03f40)
                                                   	github.com/hajimehoshi/ebiten/v2@v2.2.0-alpha.11.0.20210724070913-1706d9436a78/internal/uidriver/glfw/ui.go:745 +0x40
                                                                                                                                                                             github.com/hajimehoshi/ebiten/v2/internal/uidriver/glfw.(*UserInterface).init(0xb03f40)
                                               	github.com/hajimehoshi/ebiten/v2@v2.2.0-alpha.11.0.20210724070913-1706d9436a78/internal/uidriver/glfw/ui.go:878 +0x140
                                                                                                                                                                      github.com/hajimehoshi/ebiten/v2/internal/uidriver/glfw.(*UserInterface).Run.func1.2()
                                       	github.com/hajimehoshi/ebiten/v2@v2.2.0-alpha.11.0.20210724070913-1706d9436a78/internal/uidriver/glfw/run_notsinglethread.go:47 +0x20
                                                                                                                                                                             github.com/hajimehoshi/ebiten/v2/internal/thread.(*OSThread).Loop(0x4000012180)
                                       	github.com/hajimehoshi/ebiten/v2@v2.2.0-alpha.11.0.20210724070913-1706d9436a78/internal/thread/thread.go:51 +0x60
                                                                                                                                                         github.com/hajimehoshi/ebiten/v2/internal/uidriver/glfw.(*UserInterface).Run(0xb03f40, {0x874f68?, 0x1059fc0?})
                                                   	github.com/hajimehoshi/ebiten/v2@v2.2.0-alpha.11.0.20210724070913-1706d9436a78/internal/uidriver/glfw/run_notsinglethread.go:60 +0x1c0
                                                                                                                                                                                              github.com/hajimehoshi/ebiten/v2.RunGame({0x873f28?, 0x40000fa000})
                                            	github.com/hajimehoshi/ebiten/v2@v2.2.0-alpha.11.0.20210724070913-1706d9436a78/run.go:158 +0xd4
                                                                                                                                               github.com/liamg/darktile/internal/app/darktile/gui.(*GUI).Run(0x40000fa000)
      	github.com/liamg/darktile/internal/app/darktile/gui/gui.go:99 +0x1b8
                                                                            github.com/liamg/darktile/internal/app/darktile/cmd.glob..func2(0x40000c2200?, {0x7d3f83?, 0x4?, 0x7d3f87?})
                                                                                                                                                                                        	github.com/liamg/darktile/internal/app/darktile/cmd/root.go:130 +0xbd4
                                                 github.com/spf13/cobra.(*Command).execute(0xae9640, {0x4000210080, 0x0, 0x0})
                                                                                                                              	github.com/spf13/cobra@v1.1.3/command.go:852 +0x554
                                                                                                                                                                                   github.com/spf13/cobra.(*Command).ExecuteC(0xae9640)
                  	github.com/spf13/cobra@v1.1.3/command.go:960 +0x310
                                                                           github.com/spf13/cobra.(*Command).Execute(...)
                                                                                                                         	github.com/spf13/cobra@v1.1.3/command.go:897
                                                                                                                                                                            github.com/liamg/darktile/internal/app/darktile/cmd.Execute()
                    	github.com/liamg/darktile/internal/app/darktile/cmd/root.go:153 +0x224
                                                                                              main.main()
                                                                                                         	github.com/liamg/darktile/cmd/darktile/main.go:75 +0x1c
```

maybe its something with qemu, I can try tomorrow on real device, but no need to block this PR

Reviewed-by: kirillrdy <kirillrdy@users.noreply.github.com>
