From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/noXlibs breaks gtk2 / gtk3 / gtk4
Date: Mon, 13 Sep 2021 05:35:55 +0000
Message-ID: <135810.c917856652@nixpkgs.nixlore.dev>
In-Reply-To: <135810@nixpkgs.nixlore.dev>
References: <135810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135810#issuecomment-917856652
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is currently preventing me from updating my NixOS boxes as well. 4 different machines actually which share similar configs. 

`gtk4` basically hangs. `nix` dumps logs griping about `meson` and `ninja` ( perhaps a battle tested build system might be more suitable for a project like `gtk` 😡 ).

I doubt this is a Nix issue. My guess based on the logs is that `ninja` attempts `rm -r $PWD` or a similar directory deletion which has open file descriptors.
