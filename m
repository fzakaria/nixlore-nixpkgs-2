From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init 1.3.0
Date: Sat, 14 Oct 2023 01:40:24 +0000
Message-ID: <257063.c1762467047@nixpkgs.nixlore.dev>
In-Reply-To: <257063@nixpkgs.nixlore.dev>
References: <257063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257063#issuecomment-1762467047
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, one more thing I forgot to mention: this might be fairly minor, but `installer.sh` (which is not being invoked here) [copies over](https://github.com/LunarVim/LunarVim/blob/15dc5292922b8b6009db645225bfee1f26796a68/utils/installer/install.sh#L436) a [default configuration](https://github.com/LunarVim/LunarVim/blob/1.3.0/utils/installer/config.example.lua), and LunarVim [also does this](https://github.com/LunarVim/LunarVim/blob/15dc5292922b8b6009db645225bfee1f26796a68/lua/lvim/config/init.lua#L64) when it's started up if it detects that it's been deleted.
Even if we keep `utils/installer/config.example.lua`, it will be copied over as read-only; this is an annoying out-of-the-box experience.
The way I've fixed this in my personal derivation is to replicate this functionality [here](https://github.com/LunarVim/LunarVim/blob/1.3.0/utils/bin/lvim.template#L2C1-L2C1):
```nix
installPhase = ''
  ...
  sed -i "2 i\\
          if [ ! -f \$HOME/.config/lvim/config.lua ]; then \\
            mkdir -p \$HOME/.config/lvim
            cp $out/utils/installer/config.example.lua \$HOME/.config/lvim/config.lua \\
            chmod +w \$HOME/.config/lvim/config.lua \\
          fi
  " $out/bin/lvim
  ...
''
```
