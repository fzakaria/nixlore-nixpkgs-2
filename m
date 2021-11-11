From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetPackage: fix nativeBuildInputs
Date: Thu, 11 Nov 2021 20:35:34 +0000
Message-ID: <145533.c966607743@nixpkgs.nixlore.dev>
In-Reply-To: <145533@nixpkgs.nixlore.dev>
References: <145533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145533#issuecomment-966607743
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw the keepass build is not reproducible because something saves the timestamp. and the lib version changes randomly?
```
--- /nix/store/n9ayklqngh4byr7ybgclydxi3wl6x0mn-keepass-2.48.1
+++ /nix/store/n9ayklqngh4byr7ybgclydxi3wl6x0mn-keepass-2.48.1.check
│   --- /nix/store/n9ayklqngh4byr7ybgclydxi3wl6x0mn-keepass-2.48.1/lib
├── +++ /nix/store/n9ayklqngh4byr7ybgclydxi3wl6x0mn-keepass-2.48.1.check/lib
│ │   --- /nix/store/n9ayklqngh4byr7ybgclydxi3wl6x0mn-keepass-2.48.1/lib/dotnet
│ ├── +++ /nix/store/n9ayklqngh4byr7ybgclydxi3wl6x0mn-keepass-2.48.1.check/lib/dotnet
│ │ │   --- /nix/store/n9ayklqngh4byr7ybgclydxi3wl6x0mn-keepass-2.48.1/lib/dotnet/keepass
│ │ ├── +++ /nix/store/n9ayklqngh4byr7ybgclydxi3wl6x0mn-keepass-2.48.1.check/lib/dotnet/keepass
│ │ │ │   --- /nix/store/n9ayklqngh4byr7ybgclydxi3wl6x0mn-keepass-2.48.1/lib/dotnet/keepass/KeePass.exe
│ │ │ ├── +++ /nix/store/n9ayklqngh4byr7ybgclydxi3wl6x0mn-keepass-2.48.1.check/lib/dotnet/keepass/KeePass.exe
│ │ │ │ ├── pedump {}
│ │ │ │ │ @@ -1,12 +1,12 @@
│ │ │ │ │  
│ │ │ │ │  COFF Header:
│ │ │ │ │  	                Machine: 0x014c
│ │ │ │ │  	               Sections: 0x0003
│ │ │ │ │ -	             Time stamp: 0x618d7e37
│ │ │ │ │ +	             Time stamp: 0x618d7e48
│ │ │ │ │  	Pointer to Symbol Table: 0x00000000
│ │ │ │ │  	   	   Symbol Count: 0x00000000
│ │ │ │ │  	   Optional Header Size: 0x00e0
│ │ │ │ │  	   	Characteristics: 0x0022
│ │ │ │ │  
│ │ │ │ │  PE Header:
│ │ │ │ │  	         Magic (0x010b): 0x010b
│ │ │ │   --- /nix/store/n9ayklqngh4byr7ybgclydxi3wl6x0mn-keepass-2.48.1/lib/dotnet/keepass/KeePassLib.dll
│ │ │ ├── +++ /nix/store/n9ayklqngh4byr7ybgclydxi3wl6x0mn-keepass-2.48.1.check/lib/dotnet/keepass/KeePassLib.dll
│ │ │ │ ├── pedump {}
│ │ │ │ │ @@ -1,12 +1,12 @@
│ │ │ │ │  
│ │ │ │ │  COFF Header:
│ │ │ │ │  	                Machine: 0x014c
│ │ │ │ │  	               Sections: 0x0003
│ │ │ │ │ -	             Time stamp: 0x618d7e33
│ │ │ │ │ +	             Time stamp: 0x618d7e45
│ │ │ │ │  	Pointer to Symbol Table: 0x00000000
│ │ │ │ │  	   	   Symbol Count: 0x00000000
│ │ │ │ │  	   Optional Header Size: 0x00e0
│ │ │ │ │  	   	Characteristics: 0x2022
│ │ │ │ │  
│ │ │ │ │  PE Header:
│ │ │ │ │  	         Magic (0x010b): 0x010b
│ │   --- /nix/store/n9ayklqngh4byr7ybgclydxi3wl6x0mn-keepass-2.48.1/lib/pkgconfig
│ ├── +++ /nix/store/n9ayklqngh4byr7ybgclydxi3wl6x0mn-keepass-2.48.1.check/lib/pkgconfig
│ │ │   --- /nix/store/n9ayklqngh4byr7ybgclydxi3wl6x0mn-keepass-2.48.1/lib/pkgconfig/KeePassLib.pc
│ │ ├── +++ /nix/store/n9ayklqngh4byr7ybgclydxi3wl6x0mn-keepass-2.48.1.check/lib/pkgconfig/KeePassLib.pc
│ │ │ @@ -1,6 +1,6 @@
│ │ │  Libraries=/nix/store/n9ayklqngh4byr7ybgclydxi3wl6x0mn-keepass-2.48.1/lib/dotnet/keepass/KeePassLib.dll
│ │ │  
│ │ │  Name: KeePassLib
│ │ │  Description: KeePassLib
│ │ │ -Version: 2.48.1.37017
│ │ │ +Version: 2.48.1.37026
│ │ │  Libs: -r:KeePassLib.dll
```
