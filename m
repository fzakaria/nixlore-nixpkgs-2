From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-vm-tools: 11.3.5 -> 12.0.0
Date: Sat, 12 Mar 2022 22:46:26 +0000
Message-ID: <163685.rc825360367@nixpkgs.nixlore.dev>
In-Reply-To: <163685.patch.435a197faa52@nixpkgs.nixlore.dev>
References: <163685@nixpkgs.nixlore.dev> <163685.patch.435a197faa52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163685#discussion_r825360367
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/open-vm-tools/default.nix b/pkgs/applications/virtualization/open-vm-tools/default.nix
> @@ -8,24 +8,38 @@
> [...]
>        ++ lib.optionals withX [ gdk-pixbuf-xlib gtk3 gtkmm3 libX11 libXext libXinerama libXi libXrender libXrandr libXtst ];
>  
> +  patches = [
> +    # glibc 2.35 and GCC 11 & 12 reporting possible array bounds overflow
> +    # Will be fixed in the release after 12.0.0
> +    (fetchpatch {
> +      url = "https://github.com/vmware/open-vm-tools/commit/de6d129476724668b8903e2a87654f50ba21b1b2.patch";
> +      sha256 = "1xn76idqqilabmcr53h3skff3zb683kw3863im72aj04s6mzp40l";

```suggestion
      sha256 = "1cqhm868g40kcp8qzzwq10zd4bah9ypaw1qawnli5d240mlkpfhh";
```
