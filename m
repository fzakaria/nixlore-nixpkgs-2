From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dear ImGui package request
Date: Sun, 12 Dec 2021 17:06:46 +0000
Message-ID: <147527.c991934369@nixpkgs.nixlore.dev>
In-Reply-To: <147527@nixpkgs.nixlore.dev>
References: <147527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147527#issuecomment-991934369
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amntChickens I was able to build it. I used one of their examples (`examples/example_null`) to verify it builds successfully. The `default.nix` file contained this:

```
{ pkgs ? import /home/bjorn/Projektujo/Aliaj/nixpkgs { }}:
with pkgs;

pkgs.mkShell {
  nativeBuildInputs = [ cmake ];
  buildInputs = [ imgui ];
  name = "test";
  # Delete this variable from Makefile and set it here
  IMGUI_DIR = "${imgui}/include/imgui";
}
```

And running the `make all` on the shell gave me the following input:
```
g++ -I/nix/store/k1405mz7xap6p5mc9mzd9r2rchncv0k2-imgui-1.85/include/imgui -g -Wall -Wformat -c -o main.o main.cpp
g++ -I/nix/store/k1405mz7xap6p5mc9mzd9r2rchncv0k2-imgui-1.85/include/imgui -g -Wall -Wformat -c -o imgui.o /nix/store/k1405mz7xap6p5mc9mzd9r2rchncv0k2-imgui-1.85/include/imgui/imgui.cpp
g++ -I/nix/store/k1405mz7xap6p5mc9mzd9r2rchncv0k2-imgui-1.85/include/imgui -g -Wall -Wformat -c -o imgui_demo.o /nix/store/k1405mz7xap6p5mc9mzd9r2rchncv0k2-imgui-1.85/include/imgui/imgui_demo.cpp
g++ -I/nix/store/k1405mz7xap6p5mc9mzd9r2rchncv0k2-imgui-1.85/include/imgui -g -Wall -Wformat -c -o imgui_draw.o /nix/store/k1405mz7xap6p5mc9mzd9r2rchncv0k2-imgui-1.85/include/imgui/imgui_draw.cpp
g++ -I/nix/store/k1405mz7xap6p5mc9mzd9r2rchncv0k2-imgui-1.85/include/imgui -g -Wall -Wformat -c -o imgui_tables.o /nix/store/k1405mz7xap6p5mc9mzd9r2rchncv0k2-imgui-1.85/include/imgui/imgui_tables.cpp
g++ -I/nix/store/k1405mz7xap6p5mc9mzd9r2rchncv0k2-imgui-1.85/include/imgui -g -Wall -Wformat -c -o imgui_widgets.o /nix/store/k1405mz7xap6p5mc9mzd9r2rchncv0k2-imgui-1.85/include/imgui/imgui_widgets.cpp
g++ -o example_null main.o imgui.o imgui_demo.o imgui_draw.o imgui_tables.o imgui_widgets.o -I/nix/store/k1405mz7xap6p5mc9mzd9r2rchncv0k2-imgui-1.85/include/imgui -g -Wall -Wformat
Build complete for Linux
```
