From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate usage of OpenGL utilties and NixOS options.
Date: Sat, 23 Mar 2024 12:59:02 +0000
Message-ID: <141803.c2016488246@nixpkgs.nixlore.dev>
In-Reply-To: <141803@nixpkgs.nixlore.dev>
References: <141803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141803#issuecomment-2016488246
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there's community projects like nixGL and others who likely have hard coded the path. And there's a potential that we could never fully remove it without breaking someone

nixGL appears to be actively maintained. I don't think we need to worry about breaking it as they can simply adapt.

Also, we could simply keep providing the old path in both NixOS and binaries with a preference for the new path and that should work out fine.

> Fun fact: cudaPackages don't ship the driver (except for `cuda_compat` for jetsons). All the relevant stuff comes with nvidia_x11 or with the datacenter driver.

Oh, okay. I'll leave it to you CUDA people to figure that out. I will only be lifting drivers to this interface on a best-effort basis and the rest will keep using their legacy interface with a minor implementation change.

Though if you forsee possible issues you could have mapping your driver to this interface, let me know so that we can design the interface better from the start.

> Interesting. Would we somehow have to filter the glvnd/opencl loader/vulkan loader configs that come with the drivers to enforce that the declarative configuration be implemented?

That or simply write our own. Though I'll only be adding the `default` option where it is feasible; currently, I only know that Vulkan has sane mechanisms for this.

***

Some issues I still need to think about:

- How to handle drivers that only support 64 bit?
  - Will have to filter that somehow
- How to handle APIs that can only have a single exclusive driver?
  - Only have a `driver` option on the API, rather than `drivers`?
  - Have `drivers` but only install the default driver?
