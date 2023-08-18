From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texstudio: add qtwayland as dependency
Date: Fri, 18 Aug 2023 19:41:14 +0000
Message-ID: <249937.c1684361671@nixpkgs.nixlore.dev>
In-Reply-To: <249937@nixpkgs.nixlore.dev>
References: <249937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249937#issuecomment-1684361671
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why is this needed?

Oh sorry for not explaining.
When setting
```nix
home.sessionVariables = {
      QT_QPA_PLATFORM = "wayland";
};
```
to get native wayland support it otherwise crashes with
```
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
Available platform plugins are: offscreen, minimalegl, vkkhrdisplay, linuxfb, vnc, minimal, eglfs, xcb.
Aborted (core dumped)
```
I also verified using xeyes that the env variable is needed to get native wayland support. There also seems to be a bit of previous art in nixpkgs https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20qtwayland&type=code
