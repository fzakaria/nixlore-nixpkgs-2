From: "ymrtech" <ymrtech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve
Date: Mon, 24 Apr 2023 01:24:53 +0000
Message-ID: <226671.c1519248595@nixpkgs.nixlore.dev>
In-Reply-To: <226671@nixpkgs.nixlore.dev>
References: <226671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226671#issuecomment-1519248595
X-GitHub-Login: ymrtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jshcmpbll thanks, had to wrap my head around pinning a specific nixpkgs commit, but I managed to get the system updated based on your commit suggestion. Adding this here in case it helps anybody else:

`let
  pkgs = import (builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/6b5a17c57d424baa3411fae0d321f94f4d85efe3.tar.gz";
  }) {
    config.allowUnfree = true;
    config.permittedInsecurePackages = [
      "python-2.7.18.6"
    ];
  };
  myDavinci = pkgs.davinci-resolve;
in
`
and replacing davinci-resolve with myDavinci in system or user packages
