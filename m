From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: update, switch to qt6, clean up, etc
Date: Mon, 01 May 2023 12:17:09 +0000
Message-ID: <228872.c1529647903@nixpkgs.nixlore.dev>
In-Reply-To: <228872@nixpkgs.nixlore.dev>
References: <228872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228872#issuecomment-1529647903
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for picking this up!

I just tested it on two machines and it worked quite well. 

With OpenGL, everything I tested worked, Vulkan crashed after a short time on Intel Arc (but worked on AMD Vega), though I don’t think that is something we can fix in nixpkgs.

While yuzu should now support Wayland, that requires `qtwayland` to be used as a build input, otherwise it doesn’t find the platform plugin. However, when I tried compiling it like that, with OpenGL everything had darker colours (like it had a wrong gamma value) and with Vulkan it crashed after a short time, though I’m not sure if it works for other people.
I think we should either force `QT_QPA_PLATFORM` to `xcb` again (because without `qtwayland`, it doesn’t start on Wayland), or build it with `qtwayland` (and hope that it works for most people).

Also, nice that you could find the git metadata for the early-access branch, so we can reconstruct the source exactly. Because the source in pineapple’s repository is only tested on their build pipeline, [we had problems using it in the past](https://github.com/pineappleEA/pineapple-src/pull/50).
