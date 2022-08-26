From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice: 11.1.0.9615 -> 11.1.0.11664
Date: Fri, 26 Aug 2022 14:01:40 +0000
Message-ID: <178289.c1228528587@nixpkgs.nixlore.dev>
In-Reply-To: <178289@nixpkgs.nixlore.dev>
References: <178289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178289#issuecomment-1228528587
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is qt4 still needed? See [#174634 (`67beee6`)](https://github.com/NixOS/nixpkgs/pull/174634/commits/67beee6bad8ecbafd4d089c129181ec97bcd0014)

It‘s necessary for some libraries in wps
```
auto-patchelf: 10 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libQtCore.so.4 wanted by /nix/store/1wbqrayq6ayxrv7nal32kz32a4chsl7x-wpsoffice-11.1.0.11664/opt/kingsoft/wps-office/office6/librpcetapi.so
error: auto-patchelf could not satisfy dependency libQtNetwork.so.4 wanted by /nix/store/1wbqrayq6ayxrv7nal32kz32a4chsl7x-wpsoffice-11.1.0.11664/opt/kingsoft/wps-office/office6/librpcetapi.so
error: auto-patchelf could not satisfy dependency libQtXml.so.4 wanted by /nix/store/1wbqrayq6ayxrv7nal32kz32a4chsl7x-wpsoffice-11.1.0.11664/opt/kingsoft/wps-office/office6/librpcetapi.so
error: auto-patchelf could not satisfy dependency libQtCore.so.4 wanted by /nix/store/1wbqrayq6ayxrv7nal32kz32a4chsl7x-wpsoffice-11.1.0.11664/opt/kingsoft/wps-office/office6/librpcwpsapi.so
error: auto-patchelf could not satisfy dependency libQtNetwork.so.4 wanted by /nix/store/1wbqrayq6ayxrv7nal32kz32a4chsl7x-wpsoffice-11.1.0.11664/opt/kingsoft/wps-office/office6/librpcwpsapi.so
error: auto-patchelf could not satisfy dependency libQtXml.so.4 wanted by /nix/store/1wbqrayq6ayxrv7nal32kz32a4chsl7x-wpsoffice-11.1.0.11664/opt/kingsoft/wps-office/office6/librpcwpsapi.so
error: auto-patchelf could not satisfy dependency libQtCore.so.4 wanted by /nix/store/1wbqrayq6ayxrv7nal32kz32a4chsl7x-wpsoffice-11.1.0.11664/opt/kingsoft/wps-office/office6/librpcwppapi.so
error: auto-patchelf could not satisfy dependency libQtNetwork.so.4 wanted by /nix/store/1wbqrayq6ayxrv7nal32kz32a4chsl7x-wpsoffice-11.1.0.11664/opt/kingsoft/wps-office/office6/librpcwppapi.so
error: auto-patchelf could not satisfy dependency libQtXml.so.4 wanted by /nix/store/1wbqrayq6ayxrv7nal32kz32a4chsl7x-wpsoffice-11.1.0.11664/opt/kingsoft/wps-office/office6/librpcwppapi.so
error: auto-patchelf could not satisfy dependency libXv.so.1 wanted by /nix/store/1wbqrayq6ayxrv7nal32kz32a4chsl7x-wpsoffice-11.1.0.11664/opt/kingsoft/wps-office/office6/libavdevice.so.58.10.100

```
Maybe I can try to remove these libraries
