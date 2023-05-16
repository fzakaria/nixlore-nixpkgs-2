From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpib-ctypes: init at 0.3.0
Date: Tue, 16 May 2023 07:49:36 +0000
Message-ID: <231989.c1549169986@nixpkgs.nixlore.dev>
In-Reply-To: <231989@nixpkgs.nixlore.dev>
References: <231989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231989#issuecomment-1549169986
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Actually, something else is probably missing. The package loads `['libgpib.so.0', 'gpib-32.so']` in `gpib/gpib.py`. This has to come from somewhere. If you aren't running NixOS, it might be already available in your system and work, but there is a dependency missing here. You'd need to do two things:
> > > 
> > > * identify and, if not packaged, package the native dependency and add it to buildInputs
> > > * patch `gpib.py` to include the path to the dependency withing the nix store in place of just `libgpib`. You'd probably use something like `substituteAll` for this.
> > 
> > 
> > Can you elaborate more on how to achieve this? (Also a newbie here) Current derivation is not building, maybe this is the cause. You can take a look at the error message on this thread.
> 
> currently derivation is not building because of
> 
> ```
> ERROR: Could not find a version that satisfies the requirement pytest-runner (from versions: none)
> ERROR: No matching distribution found for pytest-runner
> ```
> 
> it can be fixed by adding `pytest-runner` to `checkInputs`
> 
> after that we will need to deal with missing libgpib
> 
> ```
>   /build/gpib_ctypes-0.3.0/gpib_ctypes/gpib/gpib.py:54: UserWarning: GPIB library not found. Please manually load it using _load_lib(filename). All GPIB functions will raise OSError until the library is manually loaded.
> ```

Added `pytest-runner` and it builds with warning about the missing GPIB library. Need to add those next. Thanks!
