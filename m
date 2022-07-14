From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix hdfview issue 179793 and bump hdfview to 3.1.4
Date: Thu, 14 Jul 2022 20:13:52 +0000
Message-ID: <180613.rc921534449@nixpkgs.nixlore.dev>
In-Reply-To: <180613.patch.73ba71eae6d9@nixpkgs.nixlore.dev>
References: <180613@nixpkgs.nixlore.dev> <180613.patch.73ba71eae6d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180613#discussion_r921534449
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdfview/default.nix b/pkgs/tools/misc/hdfview/default.nix
> @@ -2,29 +2,34 @@
> [...]
>    };
>  
>    nativeBuildInputs = [
> -    ant jdk
> -    nettools  # "hostname" required
> +    ant
> +    jdk
> +    nettools # "hostname" required

(FWIW there's actually a special `hostname` package which should be used in most cases instead, because the correct underlying package varies by os)

_That said_, with either of these when I try building this on nixos aarch64 (emulated) I get:
```
/build/hdfview-3.1.4/build.xml:146: Execute failed: java.io.IOException: Cannot run program "hostname" (in directory "/build/hdfview-3.1.4"): error=0, Failed to exec spawn helper: pid: 108, exit value: 1
```
If you dig in to `build.xml` it looks like all that's being done with `hostname` is attempting to detect building on an ubuntu machine.
```xml
<exec executable="hostname" outputproperty="computer.hostname"/>
<condition property="isUbuntu">
<contains string="${computer.hostname}" substring="ubuntu"/>
</condition>
```
I would suggest replacing whole block with e.g.
```xml
<condition property="isUbuntu" value="false"/>
```
through patching. `hostname` is never going to give a real answer anyway inside the sandbox as it would introduce an impurity.

This way you could drop the `hostname` requirement entirely.
