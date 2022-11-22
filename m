From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bottles: 2022.10.14.1 -> 2022.11.14
Date: Tue, 22 Nov 2022 17:56:23 +0000
Message-ID: <202265.c1324048876@nixpkgs.nixlore.dev>
In-Reply-To: <202265@nixpkgs.nixlore.dev>
References: <202265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202265#issuecomment-1324048876
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I can say that now the package can be given a look at. I need help with these things:
- The `vulkan-cli` package works as a library, but it doesn't work at all as an application. The main post says the problems I had making it work.
  - If it can't be made to work, then a dirty solution would be to not put it in `all-packages.nix`
- ~The FHS packages are copied from Heroic, and there is probably stuff that can be removed.~
  - Also, I'm making a separate FHS derivation for both `bottles` and `bottles-cli`. There is probably a better way to do it.
- The Steam Runtime option needs testing.
  - Maybe the checkbox could be forcefully disabled.
- Bottles shows a toggle for vkBasalt even if it's not installed in the environment (and due to being a Vulkan validation layer, just being in the path isn't enough). I have no idea how to solve it (maybe edit the text that describes the option, as a last resort?).
