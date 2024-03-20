From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate usage of OpenGL utilties and NixOS options.
Date: Wed, 20 Mar 2024 22:46:14 +0000
Message-ID: <141803.c2010803483@nixpkgs.nixlore.dev>
In-Reply-To: <141803@nixpkgs.nixlore.dev>
References: <141803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141803#issuecomment-2010803483
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the NixOS module change, I came up with these terms:

- acceleration API = an API standard which intends to provide hardware-assisted compute acceleration such as OpenGL, Vulkan or CUDA
- driver = userspace library component which implements one or more hardware-based acceleration APIs

***

The usage of the NixOS options API would then look a little like this:

```Nix
{
  hardware.acceleration.opengl.enable = true;
  hardware.drivers.mesa.enable = true;
}
```

Individual drivers would also have a `package` option which is a package selector for the specific package to use aswell as driver-specific settings. (More on the package selector data type when I have a more concrete implementation but it'd allow setting 64/32 bit using a single value.)

Each acceleration API would have a `drivers` option which is an attrset with driver names as keys and package selectors as values. These could then be overridden indivually. The intention behind this is to enable use-cases where e.g. different versions of the same driver are required for different APIs or a specific driver must be disabled for one API but enabled in all others.  
All enabling a driver would do would be to insert the driver's package into the options of all APIs that it implements.

Additionally, accel APIs have a `default` option if the API supports setting one and of course API-specific knobs.

Here's an example of how a non-trivial driver config could look like:

```Nix
{
  hardware.drivers.mesa.enable = true; # Would be default if GUI is enabled
  hardware.drivers.mesa.package = p: p.mesa_42; # Perhpaps possible at some point
  hardware.drivers.amdvlk.enable = true;
  hardware.drivers.amdgpu-pro.enable = true;
  hardware.drivers.cuda.enable = true;
  hardware.drivers.cuda.package = p: p.cudaPackages_12;

  hardware.acceleration.vulkan.enable = true;
  # Ideally you could specify the concrete driver name ("RADV", "radeonsi", "zink"
  # etc.) here but I don't think that'd be possible to implement
  hardware.acceleration.vulkan.default = "mesa"; # AMDVLK is still present but mesa's drivers are preferred
  hardware.acceleration.vulkan.drivers.amdgpu-pro = null; # Disable the vulkan driver; can't ever be used
  # Perhaps instead:
  # hardware.drivers.amdgpu-pro.apis = [ "opencl" ]; # to not insert itself into drivers other than OpenCL?

  hardware.acceleration.opencl.enable = true;
  hardware.acceleration.opencl.default = "amdgpu-pro"; # OpenCL from AMDGPU-PRO
}
```

***

It's currently not possible to know which `.so` implements which driver and all drivers are thrown into the same directory but the NixOS API drafted above requires this information for fine-grained control, so we will have to define an interface here. I've been thinking of defining the `drivers` output to contain all driver bits and subdivide it into driver subdirs like this

    vulkan/lib/libvulkan_radeon.so
    vulkan/share/vulkan/icd.d/radeon_icd.x86_64.json
    vulkan/...
    cuda/...
    opengl/...

Alternatively, I had thought of using multiple outputs; one for each driver. I kinda like that approach more as it generally strikes me as cleaner and has the potential to reduce closure size (`mesa.drivers` is ~200M) but am not sure about potential naming conflicts or other downsides of those.

In light of this, I'd also like to propose to split the global lib dirs into accel API subdirs for clean separation.  
Though as @SomeoneSerge said, the NixOS options are a lot more critical to UX and therefore the first steps. Global path name and other changes are almost entirely tangential and could happen independantly but I'd appreciate if they came after the NixOS options changes such that we can let the knowledge we gained from the NixOS options influence their design.

***

Anyhow, that's my current draft. Let me know what you think.
