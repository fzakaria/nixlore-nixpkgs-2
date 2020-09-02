From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/manual: add pkg to the lexical scope of opengl.extraPackages
Date: Wed, 02 Sep 2020 21:45:37 +0000
Message-ID: <96960.rc482504698@nixpkgs.nixlore.dev>
In-Reply-To: <96960.patch.c8d430a1e2bf@nixpkgs.nixlore.dev>
References: <96960@nixpkgs.nixlore.dev> <96960.patch.c8d430a1e2bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96960#discussion_r482504698
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/gpu-accel.xml b/nixos/doc/manual/configuration/gpu-accel.xml
> @@ -100,7 +100,7 @@ Platform Vendor      Advanced Micro Devices, Inc.</screen>
>         support. For example, for Gen8 and later GPUs, the following
>         configuration can be used:
> 
> -	      <programlisting><xref linkend="opt-hardware.opengl.extraPackages"/> = [
> +	      <programlisting><xref linkend="opt-hardware.opengl.extraPackages"/> = with pkgs; [
>    intel-compute-runtime

with pkgs should probably be avoid if possible, for an example, we could probably do
```suggestion
	      <programlisting><xref linkend="opt-hardware.opengl.extraPackages"/> = [
  pkgs.intel-compute-runtime
```
