From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: add a section about enabling OpenCL for AMD GPUs
Date: Fri, 17 Jul 2020 16:50:12 +0000
Message-ID: <93290.rc456558184@nixpkgs.nixlore.dev>
In-Reply-To: <93290.patch.45edd3b41848@nixpkgs.nixlore.dev>
References: <93290@nixpkgs.nixlore.dev> <93290.patch.45edd3b41848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93290#discussion_r456558184
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/gpu-accel.xml b/nixos/doc/manual/configuration/gpu-accel.xml
> @@ -0,0 +1,104 @@
> [...]
> +];</programlisting>
> +      </para>
> +
> +      <para>
> +	It is also possible to use the OpenCL Image extension without a
> +	system-wide installation of the <package>rocm-runtime-ext</package>
> +	package by setting the <varname>ROCR_EXT_DIR</varname> environment
> +	variable to the directory that contains the extension:

Isn't this handled by the `setup-hook.sh` for `rocm-runtime-ext`? If you enter a `nix-shell` with it as a dependency, the environment variable should be set.
