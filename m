From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Tue, 02 Feb 2021 19:37:16 +0000
Message-ID: <100655.c771921402@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-771921402
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe that's a mistake I found about 2 hours after sending the instructions here. If you ask Steam to verify soldier's files, rebuild steam-runtime-tools, and copy all three results again, it should go away with the current version.

this is a fresh build of the steam-runtime-tools branch so that's not the issue, but i tried rebuilding to be sure.

> Edit: I should also probably clarify that these errors about libstdc++.so.0 are due to Steam preload of gameoverlayrenderer.so, and that, since every package build from my nixpkgs (anything you have globally, for example) uses a glibc that knows /run/current-system/sw/etc/ld.so.cache, and therefore should find the library. So, if it isn't the problem I already fixed, it's most likely another issue with my build of pressure-vessel.

`strings /run/current-system/sw/etc/ld.so.cache | grep libstdc++.so` does not return anything. is that intentional?
