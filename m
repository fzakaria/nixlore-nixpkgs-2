From: "WhyNotHugo" <WhyNotHugo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing vim plugins results in vim not reading the default configuration file
Date: Tue, 26 Jul 2022 07:59:32 +0000
Message-ID: <177375.c1195140461@nixpkgs.nixlore.dev>
In-Reply-To: <177375@nixpkgs.nixlore.dev>
References: <177375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177375#issuecomment-1195140461
X-GitHub-Login: WhyNotHugo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> well the fact that my neovim configuration does not break apart when run on another distro where the default sysinit.vim would break it if it was read is a feature. Being hermetic is a goal for many people and it does have use cases.

I understand that being hermetic is important to some, but perhaps putting a disabled-by-default flag to enable hermeticism would be best. It makes sense for neovim to have its default behaviour out-of-the-box, and allow users to change that.

I really dislike the idea of having to add overrides for the overrides so I can restore the default behaviour. It adds multiple layers of complexity just to effectively do a no-op. The top layer mostly undoing what underlying layers do.

> I've been through the code but I couldn't figure out how to use that wrapRc parameter in that simple case:

I don't think anyone has been able to figure it out (if so, please share!!), hence why I believe this needs to be simplified a lot.

---

That said, I do have some ideas on how to address this situation and improve the experience. I think that the `wrapRc` parameter could be dropped entirely, and just keep `neovimRcContent`. If this last variable is non-empty, then it implies the local user has specified a configuration, so neovim should load that and not the default. If the variable is empty, then load the default neovim configuration.

I do think this yields the best of both worlds and does "the least surprising thing".

The only thing that's really not being contemplated here is the possibility of passing config snippets ([as mentioned above](https://github.com/NixOS/nixpkgs/issues/177375#issuecomment-1156968769)) along with plugins:

```
   packages.plugins = with pkgs.vimPlugins; [
     { plugin =  nvim-cmp; config = ''" viml config"; }
     { plugin =  diffview-nvim; config = '--lua config"; type = "lua";  opt=true;}
     ];
```

Honestly, I'm not sure what problem this pattern seeks to address or if it's really desirable to keep. I know packer uses this pattern, but it turned out not to improve loading of performance at all (due to neovim being async anyway). I think sticking closer to upstream will have the least surprises for most people, so perhaps it's best to avoid this syntax in favour or neovim's regular config style?
