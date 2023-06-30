From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Fri, 30 Jun 2023 07:58:14 +0000
Message-ID: <225513.c1614278875@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1614278875
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `using Plots; plot(cos, 0, 2pi)` example with Qt is working now :tada:   (On my machine anyway. I briefly tried it on a new NixOS VM and didn't see a window pop up.)

The `ImageView`/`TestImages` example from the [README](https://github.com/JuliaImages/ImageView.jl#readme) also works if you build the environment with `precompile = false`. The headless precompilation issue is being tracked at https://github.com/JuliaGraphics/Gtk.jl/issues/346. It would be cool if they could fix it upstream so we don't need to do `xvfb-run` but it's an option.
