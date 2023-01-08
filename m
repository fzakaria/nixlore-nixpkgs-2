From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glaxnimate
Date: Sun, 08 Jan 2023 08:58:55 +0000
Message-ID: <208707.c1374766082@nixpkgs.nixlore.dev>
In-Reply-To: <208707@nixpkgs.nixlore.dev>
References: <208707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208707#issuecomment-1374766082
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your effort!

> it works but when I integrate it in nixpkgs I get an error about
> 
> ```
> Package ‘qtwebkit-5.212.0-alpha4’ in /home/leo/nixpkgs/pkgs/development/libraries/qt-5/qtModule.nix:72 is marked as insecure, refusing to evaluate.
> ```
> 
> so I need to investigate

You can override that with `nixpkgs.config.permittedInsecurePackages = [ "qtwebkit-5.212.0-alpha4" ];`.

Unfortunately, this package is compiled locally and takes quite a while. I don't know why it's not built by hydra.
