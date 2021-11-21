From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulseaudio-dlna: unstable-2017-11-01 -> unstable-2021-11-09
Date: Sun, 21 Nov 2021 19:52:11 +0000
Message-ID: <146915.c974883765@nixpkgs.nixlore.dev>
In-Reply-To: <146915@nixpkgs.nixlore.dev>
References: <146915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146915#issuecomment-974883765
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Got the following error while running:
> 
> ```
> Traceback (most recent call last):
>   File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/multiprocessing/process.py", line 315, in _bootstrap
>     self.run()
>   File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/multiprocessing/process.py", line 108, in run
>     self._target(*self._args, **self._kwargs)
>   File "/nix/store/jwz6d7273pif6v1g7r0dskcls0x6jw56-pulseaudio-dlna-unstable-2021-11-09/lib/python3.9/site-packages/pulseaudio_dlna/pulseaudio.py", line 617, in run
>     self._connect(signals)
>   File "/nix/store/jwz6d7273pif6v1g7r0dskcls0x6jw56-pulseaudio-dlna-unstable-2021-11-09/lib/python3.9/site-packages/pulseaudio_dlna/pulseaudio.py", line 55, in _connect
>     self.bus = self._get_bus()
>   File "/nix/store/jwz6d7273pif6v1g7r0dskcls0x6jw56-pulseaudio-dlna-unstable-2021-11-09/lib/python3.9/site-packages/pulseaudio_dlna/pulseaudio.py", line 138, in _get_bus
>     modules = self.get_modules()
>   File "/nix/store/jwz6d7273pif6v1g7r0dskcls0x6jw56-pulseaudio-dlna-unstable-2021-11-09/lib/python3.9/site-packages/pulseaudio_dlna/pulseaudio.py", line 233, in get_modules
>     process = subprocess.Popen(
>   File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/subprocess.py", line 951, in __init__
>     self._execute_child(args, executable, preexec_fn, close_fds,
>   File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/subprocess.py", line 1821, in _execute_child
>     raise child_exception_type(errno_num, err_msg, err_filename)
> FileNotFoundError: [Errno 2] No such file or directory: 'pactl'
> ```
> 
> I think you need to add `pulseaudio` to `propagatedBuildInputs` thinking ?

`pulseaudio-dlna` picks `pactl` from `$PATH`. We could prefix `$PATH` to add it, but this hasn't changed in this PR - maybe there's valid reasons we don't hardcode this (as people might use different flavours of `pulseaudio`, and `pactl` should use the right one).
