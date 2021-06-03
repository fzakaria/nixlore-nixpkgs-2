From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hp2p: init at 3.3
Date: Thu, 03 Jun 2021 10:37:59 +0000
Message-ID: <96998.rc644683472@nixpkgs.nixlore.dev>
In-Reply-To: <96998.rc644662261@nixpkgs.nixlore.dev>
References: <96998@nixpkgs.nixlore.dev> <96998.rc644662261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96998#discussion_r644683472
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hp2p/default.nix b/pkgs/tools/networking/hp2p/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildInputs = [ openmpi ] ++ (with python2Packages; [ python numpy matplotlib plotly ]) ;
> +  pythonPath = (with python2Packages; [ numpy matplotlib plotly ]) ;
> +
> +  preConfigure = ''
> +    patchShebangs .
> +    ./autogen.sh
> +    export CC=mpicc
> +    export CXX=mpic++

We probably do not need to worry about it. None of the MPI stuff is built with cross compilation in mind. It would probably require to make all MPI implementations cross compilation friendly first.
