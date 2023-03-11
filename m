From: "Netruk44" <Netruk44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmakeFlags cannot parse spaces
Date: Sat, 11 Mar 2023 15:15:01 +0000
Message-ID: <114044.c1464932419@nixpkgs.nixlore.dev>
In-Reply-To: <114044@nixpkgs.nixlore.dev>
References: <114044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114044#issuecomment-1464932419
X-GitHub-Login: Netruk44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hitting this issue while trying to specify a generator for cmake. It appears to be impossible unless you want to use `Ninja` because most of them have spaces in them:
```
Generators
* Unix Makefiles               = Generates standard UNIX makefiles.
  Ninja                        = Generates build.ninja files.
  Ninja Multi-Config           = Generates build-<Config>.ninja files.
  Watcom WMake                 = Generates Watcom WMake makefiles.
  Xcode                        = Generate Xcode project files.
  CodeBlocks - Ninja           = Generates CodeBlocks project files.
  CodeBlocks - Unix Makefiles  = Generates CodeBlocks project files.
  CodeLite - Ninja             = Generates CodeLite project files.
  CodeLite - Unix Makefiles    = Generates CodeLite project files.
  Eclipse CDT4 - Ninja         = Generates Eclipse CDT 4.0 project files.
  Eclipse CDT4 - Unix Makefiles= Generates Eclipse CDT 4.0 project files.
  Kate - Ninja                 = Generates Kate project files.
  Kate - Unix Makefiles        = Generates Kate project files.
  Sublime Text 2 - Ninja       = Generates Sublime Text 2 project files.
  Sublime Text 2 - Unix Makefiles
                               = Generates Sublime Text 2 project files.
```
Attempting to specify `-G"Unix Makefiles"` always fails:
```
CMake Error: Could not create named generator "Unix
```
