From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Julia build system
Date: Wed, 04 Jan 2023 18:01:38 +0000
Message-ID: <208379.c1371249131@nixpkgs.nixlore.dev>
In-Reply-To: <208379@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379#issuecomment-1371249131
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it might be the missing wrapper with this I can open an image and then zoom, click and move in the frame (all in gnome wayland). For this it might be worth it to have an argument that toggles whether the gappsWrapperArgs should be added to the julia wrapper. (Maybe a package could say it needs gtk and thereby enable the wrapper args)

I tried your flake and, interestingly, get the exact same error as before. I then updated my system (22.11 release) and I don't get a seg. fault anymore, but when I move the pointer on the picture, it still changes aspect ratio and get other nasty artifacts. This may be related to Gnome Wayland compositor or some other component not playing well with the resolution of my monitor (3440x1440). I recently hit other bugs related to this.

Could you try it on your system without the gappsWrapperArgs? If it works it means that it's not necessary.

> Additionally, do you think it would be possible to implement pre-compilation without using Pkgs, maybe by using each pkg once in the build script?

All packages _are_ compiled. If you look into `.../share/julia/compiled` you'll see files for all of them. Sometimes I also see further compilation when I import a package. This may be due to it introducing a function specialization for a function defined in another package.

> Also, I think it would be nice if julia2nix had a toggle to make the file an importable function, right now I use

I thought about this as well, but for the moment I'll leave on the wish list :-)
