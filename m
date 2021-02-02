From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Tue, 02 Feb 2021 21:59:57 +0000
Message-ID: <100655.c772028894@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-772028894
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- libcidn: I couldn't find which nix expression had this;
- libGLX_indirect: this is the one that broke VR when I added it, also @smcv says probably very few games will need it;
- libvdpau: vdpau is only added when `nativeOnly == true`, but I could change that. I don't know if any games use it though;
- librenderdoc: I've never seen this one, and its particularly weird that its referenced by its full path;
- others: They're there, I think they're 64 bit only, so when the 32 bit loops check for them they fail and print these messages;

Also, even though VA-API is passed, I didn't add any specific drivers for that. I could add them though the config option like I added the nvidia ones, but I also don't know if games use this kind of video acceleration.
