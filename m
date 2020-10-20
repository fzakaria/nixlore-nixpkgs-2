From: "LuxoftAKutsan" <LuxoftAKutsan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtcreator core dumped : Could not initialize GLX
Date: Tue, 20 Oct 2020 18:25:46 +0000
Message-ID: <101202.c713051818@nixpkgs.nixlore.dev>
In-Reply-To: <101202@nixpkgs.nixlore.dev>
References: <101202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101202#issuecomment-713051818
X-GitHub-Login: LuxoftAKutsan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also tested on 
 - https://channels.nixos.org/nixpkgs-20.03-darwin 
 - https://channels.nixos.org/nixpkgs-unstable
Results are the same

Tried solution from https://github.com/NixOS/nixpkgs/issues/82959#issuecomment-657306112
Qt creator succesfull started, but crashed on "Open project" dialog 
```
alex@alex-WorkStation:~$ export QT_XCB_GL_INTEGRATION=none 
alex@alex-WorkStation:~$ nix-shell -p qtcreator --run qtcreator 

(process:14240): Gtk-WARNING **: 21:25:06.761: Locale not supported by C library.
	Using the fallback 'C' locale.
QXcbIntegration: Cannot create platform OpenGL context, neither GLX nor EGL are enabled
Qt: Session management error: None of the authentication protocols specified are supported
QXcbIntegration: Cannot create platform OpenGL context, neither GLX nor EGL are enabled

(qtcreator:14240): GLib-GIO-ERROR **: 21:25:12.557: Settings schema 'org.gtk.Settings.FileChooser' does not contain a key named 'show-type-column'
ConnectionServer error: "QLocalSocket: Remote closed" "/run/user/1000/QtCreator-tnEfIy/ClangBackEnd-14240"
/tmp/nix-shell-14228-0/rc: line 1: 14240 Trace/breakpoint trap   (core dumped) qtcreator

```
