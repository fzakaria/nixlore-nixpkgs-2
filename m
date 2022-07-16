From: "schlichtanders" <schlichtanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please add jupyterlab as tool
Date: Sat, 16 Jul 2022 17:05:10 +0000
Message-ID: <170747.c1186241217@nixpkgs.nixlore.dev>
In-Reply-To: <170747@nixpkgs.nixlore.dev>
References: <170747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170747#issuecomment-1186241217
X-GitHub-Login: schlichtanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

two current options to install jupyterlab
- `python3packages.jupyterlab` - unfortunately fails to build on current channel 22.05 (I don't understand how something can fail building if it is on a stable channel, some standard checks need to go wrong here). See issue https://github.com/NixOS/nixpkgs/issues/181748
- `jupyterWith` which is not in nixpkgs

two aspects which should just work by using jupterlab itself
- installing kernels with jupyterlab commandline
- installing extensions with jupyterlab commandline

## installing kernels
works pretty well out of the box with `python3packages.jupyterlab`, however the package is broken and cannot be installed on current 22.05 channel. I don't understand how it can be that a package is broken on the stable channel...
probably a good reason to make this a proper tool instead of python package

the mentioned `jupyterWith` defaults to a declarative way of defining kernels which for most users is just overpowered if the standard jupyterlab commandline would work too.

## installing extensions

haven't tried this yet for `python3packages.jupyterlab`, but for `jupyterWith` it is anyway manual, hence probably a similar manual approach could be taken for `python3packages.jupyterlab`

## summary

please
- add jupyterlab as a tool to make it a stable component of nixpkgs
- or improve the autotesting of python3packages.jupyterlab when releasing a new nixpkgs channel
