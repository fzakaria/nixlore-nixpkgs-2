From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Sat, 10 Sep 2022 21:36:43 +0000
Message-ID: <186697.c1242808200@nixpkgs.nixlore.dev>
In-Reply-To: <186697@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#issuecomment-1242808200
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I managed to get Quarto to find jupyter (and other kernels, such as the IJulia one) after installing it as a python package, rather then the standard nix package. With Tex being installed it allows me to render to pdf perfectly, but it completely fails under HTML with
> > ```
> > ERROR: NotFound: No such file or directory (os error 2), remove '/home/leon/.cache/quarto/sass/397ef2e52d54cf686e4908b90039e9db.css'
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > As far as I can tell this comes from Deno, but I have no clue what causes it.
> 
> I had the same problem. `wrapProgram $out/bin/quarto --prefix QUARTO_DART_SASS : ${lib.makeBinPath [ nodePackages.sass ]}/sass;` in [#186697 (comment)](https://github.com/NixOS/nixpkgs/pull/186697#discussion_r967677658) fixed the problem. The problem seems to be caused by `sass` packaged with `quarto-cli`.

I think your are on the right way but I get always with your changes (https://github.com/NixOS/nixpkgs/pull/186697/commits/1f0da41d4f83971e30658a1318f1908640ba0868) the same error that you have marked to resolve.
