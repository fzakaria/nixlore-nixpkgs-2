From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: 104.0.5112.101 -> 105.0.5195.52
Date: Thu, 01 Sep 2022 23:19:11 +0000
Message-ID: <189033.c1234892165@nixpkgs.nixlore.dev>
In-Reply-To: <189033@nixpkgs.nixlore.dev>
References: <189033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189033#issuecomment-1234892165
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for your very helpful comments @lorenz (and of course also @michaeladler)! I didn't yet make the connection that `use_system_libwayland=false` caused that `libffi_pic.a` dependency. I reverted that change then (it was bad/undesirable in the first place and I only went with it as I lacked time for a better solution) and pulled in the patch that the Arch build uses that should fix the wayland-protocols incompatibilities. I just drafted up a quick commit for testing and started a local build - hopefully it'll succeed, then I can create a proper commit (where I should definitely credit you!) and we can merge things (fingers crossed).

If this doesn't work we can try using an older wayland-protocols version (upstream seems to use 1.21 - https://source.chromium.org/chromium/chromium/src/+/refs/tags/105.0.5195.52:third_party/wayland-protocols/README.chromium) or use the second option to dynamically link `libffi` and find the package via pkg-config.

(And I'll at least have more time again during this weekend.)
