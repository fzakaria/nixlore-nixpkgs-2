From: "rikhuijzer" <rikhuijzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: fix file picker and `substituteInPlace`
Date: Fri, 03 Mar 2023 12:11:05 +0000
Message-ID: <219170.c1453441692@nixpkgs.nixlore.dev>
In-Reply-To: <219170@nixpkgs.nixlore.dev>
References: <219170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219170#issuecomment-1453441692
X-GitHub-Login: rikhuijzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your review @JonaEnz. I've implemented your suggestion (well spotted by the way) and confirmed that the substitutions now work. The substitutions are to functions such as `binary_to_desktop_file()` inside `xdg-mime`. I have no idea when those functions are used, so I don't know how to test the behavior. Therefore, I fixed the substitution in 9cfc523 in the hope that it is useful for some configurations.

At the same time, I also confirmed that the `postFixup` wrapper that I added is required. Without it, `microsoft-edge` will still crash on opening a file.
