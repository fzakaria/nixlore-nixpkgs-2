From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `graph-cli` crashes at runtime
Date: Tue, 07 Feb 2023 12:26:53 +0000
Message-ID: <215079.c1420692075@nixpkgs.nixlore.dev>
In-Reply-To: <215079@nixpkgs.nixlore.dev>
References: <215079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215079#issuecomment-1420692075
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error appears to be caused by `matplotlib`. Replacing it with `matplotlib.override{enableQt = true;}` resolves the error, but results in the following messages:
```
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
```
It seems to be a wrapping issue in `matplotlib`.
