From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: J addons
Date: Sun, 07 Aug 2022 08:48:18 +0000
Message-ID: <97940.c1207360314@nixpkgs.nixlore.dev>
In-Reply-To: <97940@nixpkgs.nixlore.dev>
References: <97940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97940#issuecomment-1207360314
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[doyougnu](https://github.com/doyougnu)
Are you still using `j`? I'm trying and I don't even get `jpath` to work.
When `jconsole` starts I get:
```
|file name error
|       0!:0<jpathsep(4!:55(;:'systype fhs isroot userx ids md omitversion'),ids)]system,'/util/boot.ijs'
|[-53] /nix/store/f72xpkbl8416vrdnjcb541aipad7hqml-j-904-beta-c/bin/profile.ijs
```
I think it means it's not even finding the root of the installation.

Edit: I found that the issue happens because the package is moving `system` and the other folders to `$out/share/j/` it works fine if I change the `installPhase` to move them to `$out`
