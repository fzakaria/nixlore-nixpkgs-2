From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing vim plugins results in vim not reading the default configuration file
Date: Wed, 15 Jun 2022 21:35:56 +0000
Message-ID: <177375.c1156968769@nixpkgs.nixlore.dev>
In-Reply-To: <177375@nixpkgs.nixlore.dev>
References: <177375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177375#issuecomment-1156968769
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so I think a customRc is generated when adding plugins because of the `set packdir` / `set rtp` config. Now we could move these plugins to a XDG_DATA_DIRS path and thus removing the need to add these `set packdir ...` lines.

I would like to change the way to set plugins from: 
```
   packages.plugins = with pkgs.vimPlugins; {
     start = [
       nvim-cmp
     ];
     opt = [ ];
```
to 
```
   packages.plugins = with pkgs.vimPlugins; [
     { plugin =  nvim-cmp; config = ''" viml config"; }
     { plugin =  diffview-nvim; config = '--lua config"; type = "lua";  opt=true;}
     ];
```
like Home manager does. So adding a config to a plugin would wrap neovim's init.vim while no config would not ? that could be as surprising. I believe the best is to improve the doc with a `wrapRc = false;` example and explain how it works
