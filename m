From: "ursi" <ursi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-utils: fix vim-plug plugins
Date: Mon, 27 Sep 2021 21:28:02 +0000
Message-ID: <138349.c928297384@nixpkgs.nixlore.dev>
In-Reply-To: <138349@nixpkgs.nixlore.dev>
References: <138349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138349#issuecomment-928297384
X-GitHub-Login: ursi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I build my system from this commit, I get
```
error: attribute 'pname' missing

       at /nix/store/p4vj87ss3lk9ickvgvfi0ly1p4kadlva-source/pkgs/misc/vim-plugins/vim-utils.nix:201:50:

          200|     linkVimlPlugin = plugin: packageName: dir: ''
          201|       mkdir -p $out/pack/${packageName}/${dir}/${plugin.pname}
             |                                                  ^
          202|       ln -sf ${plugin}/${rtpPath}/* $out/pack/${packageName}/${dir}/${plugin.pname}
```
