From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Sun, 17 Jan 2021 23:21:43 +0000
Message-ID: <100655.c761898864@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-761898864
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's one thing I forgot to mention. There are changes to the entry scripts as well. I thought the we're in the tools repo, but it turns out they're in their own repository.

The changes relates to driver variables, like LIBGL_DRIVERS_PATH and VK_ICD_FILENAMES. VK_ICD_FILENAMES specifically needs to be set to paths that **don't** reference the sysroot, like plain /usr/lib/libname.so. But if we set that prior to launching Steam, it breaks the client's rendering. So for each of these variables (I did it for all of them, seems useful for the future anyway) I added a counterpart prefixed with PRESURE_VESSEL_, like PRESSURE_VESSEL_VK_ICD_FILENAMES. We set that prior to running Steam, and the scripts set it back to the actual variable it refers to.

Also, the "calling with explicit linker" part applies here as well, with the linker used being overridable through LD_LINUX _(name subject to change ;-)_ and defaulting to /lib64/ld-linux-x86-64.so.2. If we could find a way to implicitly pass the linker, this would also go away.
