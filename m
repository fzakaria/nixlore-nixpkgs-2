From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtwebengine (5.12.10) build failed on macOS
Date: Mon, 15 Mar 2021 14:05:01 +0000
Message-ID: <116358.c799446832@nixpkgs.nixlore.dev>
In-Reply-To: <116358@nixpkgs.nixlore.dev>
References: <116358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116358#issuecomment-799446832
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I found a similar issue here: #76715, `/.../-qtbase-5.12.10-dev/mkspecs/features/mac/default_post.prf:5: 'xcodeSDKInfo' is not a recognized replace function.`

This is something we see in builds on Hydra as well (e.g. see https://hydra.nixos.org/build/138418066)

> ninja: error: '../../../../../../../usr/lib/libsandbox.1.dylib', needed by 'obj/components/cdm/renderer/librenderer.a', missing and no known rule to make it

And /usr/lib/libsandbox.1.dylib is present on the filesystem and you are building without a sandbox?
