From: "sepiabrown" <sepiabrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Sat, 10 Sep 2022 17:36:50 +0000
Message-ID: <186697.c1242774103@nixpkgs.nixlore.dev>
In-Reply-To: <186697@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#issuecomment-1242774103
X-GitHub-Login: sepiabrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I managed to get Quarto to find jupyter (and other kernels, such as the IJulia one) after installing it as a python package, rather then the standard nix package. With Tex being installed it allows me to render to pdf perfectly, but it completely fails under HTML with
> 
> ```
> ERROR: NotFound: No such file or directory (os error 2), remove '/home/leon/.cache/quarto/sass/397ef2e52d54cf686e4908b90039e9db.css'
> ```
> 
> As far as I can tell this comes from Deno, but I have no clue what causes it.

I had the same problem. `wrapProgram $out/bin/quarto --prefix QUARTO_DART_SASS : ${lib.makeBinPath [ nodePackages.sass ]}/sass;` in https://github.com/NixOS/nixpkgs/pull/186697#discussion_r967677658 fixed the problem. The problem seems to be caused by `sass` packaged with `quarto-cli`.
