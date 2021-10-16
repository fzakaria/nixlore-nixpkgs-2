From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate usage of OpenGL utilties and NixOS options.
Date: Sat, 16 Oct 2021 19:36:44 +0000
Message-ID: <141803.c944993365@nixpkgs.nixlore.dev>
In-Reply-To: <141803@nixpkgs.nixlore.dev>
References: <141803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141803#issuecomment-944993365
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I propose two changes:

- move `/run/opengl-driver/` -> `/run/gpu-driver/`
  - make `/run/opengl-driver/` a symlink to `/run/gpu-driver/` for backwards compatibility of existing derivations
- `services.xserver.videoDrivers` -> `hardware.videoDrivers`
  - add a `(mkRemovedModule services.xserver.videoDrivers hardware.videoDrivers)`
