From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam crashes amdgpu with mesa 20.0.8
Date: Sat, 11 Jul 2020 16:57:01 +0000
Message-ID: <92807.c657094619@nixpkgs.nixlore.dev>
In-Reply-To: <92807@nixpkgs.nixlore.dev>
References: <92807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92807#issuecomment-657094619
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to steam Dirt Rally 2.0 requires DirectX 11, which would get translated to Vulkan by DXVK unless you put `PROTON_USE_WINED3D=1 %command%` in your launch options (with that env variable set it uses the OpenGL-based WineD3D backend). If it works that way (performance aside), it is likely a RADV issue separate from the steam crashes.
