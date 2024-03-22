From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate usage of OpenGL utilties and NixOS options.
Date: Fri, 22 Mar 2024 19:59:56 +0000
Message-ID: <141803.c2015815452@nixpkgs.nixlore.dev>
In-Reply-To: <141803@nixpkgs.nixlore.dev>
References: <141803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141803#issuecomment-2015815452
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That was my initial take as well, but there's community projects like nixGL and others who likely have hard coded the path

nixGL only sets the LD_LIBRARY_PATH? Although in all probability we must break _someone_'s workflow...

>   hardware.drivers.cuda.package = p: p.cudaPackages_12;


Fun fact: cudaPackages don't ship the driver (except for `cuda_compat` for jetsons). All the relevant stuff comes with nvidia_x11 or with the datacenter driver. 

> hardware.acceleration.opencl.default = "amdgpu-pro"

Interesting. Would we somehow have to filter the glvnd/opencl loader/vulkan loader configs that come with the drivers to enforce that the declarative configuration be implemented?
