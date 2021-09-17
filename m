From: "s-ol" <s-ol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package DaVinci Resolve
Date: Fri, 17 Sep 2021 15:27:12 +0000
Message-ID: <94032.c921886541@nixpkgs.nixlore.dev>
In-Reply-To: <94032@nixpkgs.nixlore.dev>
References: <94032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94032#issuecomment-921886541
X-GitHub-Login: s-ol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks as if it either can't open or create a file that it expects to be present, though I'm not sure why – it should have write permissions, but then I'm not very familiar with any of these c++ libs. Maybe it needs to be executed in some pre-defined directory?

your crashlog mentions a relative path `./logs/rollinglog.txt`. It seems likely that the call involving it would fail if there is no directory `logs` in the CWD when starting resolve.

Here's the desktop file from ArchLinux:

```
[Desktop Entry]
Version=1.0
Type=Application
Name=DaVinci Resolve
GenericName=DaVinci Resolve
Comment=Revolutionary new tools for editing, visual effects, color correction and professional audio post production, all in a single application!
Path=/opt/resolve/
Exec=/opt/resolve/bin/resolve %U
Terminal=false
MimeType=application/x-resolveproj;
Icon=/opt/resolve/graphics/DV_Resolve.png
StartupNotify=true
Name[en_US]=DaVinci Resolve
StartupWMClass=resolve
```

indeed it specifies `/opt/resolve/`, which has a `logs` subdirectory:
```
ls /opt/resolve/
 AppRun                  'DaVinci Resolve Panels Setup'   filelist.txt    libs        'Resolve Disk Database'
 bin                      Developer                       Fusion          logs         scripts
 BlackmagicRAWPlayer      docs                            GPUCache        LUT          share
 BlackmagicRAWSpeedTest   DolbyVision                     graphics        Media       'Technical Documentation'
 configs                  easyDCP                         installer       Onboarding   UI_Resource
 Control                  Fairlight                       installer.dat   plugins
```

However on ArchLinux, I can actually just run `/opt/resolve/bin/resolve` from anywhere, and it seems like it will change the working directory to `/opt/resolve` itself. In Nix the derivation output is read-only though, so that may also be where things are going wrong?
