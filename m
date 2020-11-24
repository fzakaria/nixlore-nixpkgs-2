From: "CheariX" <CheariX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: 11.1.5 -> 11.2.0
Date: Tue, 24 Nov 2020 08:20:26 +0000
Message-ID: <103466.rc529282117@nixpkgs.nixlore.dev>
In-Reply-To: <103466.rc528965519@nixpkgs.nixlore.dev>
References: <103466@nixpkgs.nixlore.dev> <103466.rc528965519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103466#discussion_r529282117
X-GitHub-Login: CheariX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/open-vm-tools/default.nix b/pkgs/applications/virtualization/open-vm-tools/default.nix
> @@ -23,11 +23,6 @@ stdenv.mkDerivation rec {
>    buildInputs = [ fuse glib icu libdnet libmspack libtirpc openssl pam procps rpcsvc-proto xercesc ]
>        ++ lib.optionals withX [ gdk-pixbuf-xlib gtk3 gtkmm3 libX11 libXext libXinerama libXi libXrender libXrandr libXtst ];
>  
> -  patches = [
> -    ./recognize_nixos.patch

Well... actually it works flawlessly. I'm using it for 2 weeks without any issues.
Earlier versions of `open-vm-tools` needed this patch and could be built without it (I was the one who updated the patch some time ago to match newer `open-vm-tools` version, see #75523).

I think, the reason is that `open-vm-tools` parses [/etc/os-release](https://github.com/vmware/open-vm-tools/blob/d0b7c90917f4f2afcb0583988d58bc3ec75ad023/open-vm-tools/lib/misc/hostinfoPosix.c#L1614) and used the infos contained therein.
