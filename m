From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Sun, 24 Jan 2021 12:49:02 +0000
Message-ID: <100655.c766342690@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-766342690
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> after rebuilding my system, i've determined that [LuigiPiucco@f9f099a](https://github.com/LuigiPiucco/nixpkgs/commit/f9f099a62e4ca283276587402fa21621e8169245) is actually the change that breaks steamvr on my machine.
> 
> edit: also, after removing this change proton 5.13 still works for me (amdgpu/mesa)

The purpose of that change was to add a symlink to the actual renderer for GLX. Other distributions, and pressure-vessel expects this, have the symlink point to mesa by default, and override it as you install other drivers (at least that's what I gathered). Probably, the problem was that I didn't implement this overriding for amdgpu, so the symlink would point to libGLX_mesa.so, instead of the amdgpu-specific library, if there is one. I would have expected it to be needed, pressure-vessel actively checks for this symlink, by I guess it might not have been. I will test again without the change, just to have additional confirmation it works on more than one system, but it's actually better if we don't need to change the drivers and rebuild everything.
