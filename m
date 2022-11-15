From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start chromium without `--use-gl=desktop` on raspberry pi 3 (aarch64): `ContextResult::kTransientFailure: Failed to send GpuControl.CreateCommandBuffer. `
Date: Tue, 15 Nov 2022 14:05:58 +0000
Message-ID: <200497.c1315357012@nixpkgs.nixlore.dev>
In-Reply-To: <200497@nixpkgs.nixlore.dev>
References: <200497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200497#issuecomment-1315357012
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what that flag does; I don't use Chromium.  
I assume Chromium uses opengl to some capacity though (as evidenced by that flag) and that OGL implementation must come from the system; IOW: Us. Perhaps that flag toggles between regular OGL vs OGL ES? Again, dunno.

Either way, try forcing llvmpipe. It's slow but should at least be *correct*; the latter of which I cannot confidently state about the RPI's OGL driver. 
You can force it via Mesa's environment variable. Should be `MESA_LOADER_DRIVER_OVERRIDE=llvmpipe chromium` if I'm not mistaken.
