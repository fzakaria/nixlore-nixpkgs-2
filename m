From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Tue, 04 Oct 2022 11:27:14 +0000
Message-ID: <194310.c1266816337@nixpkgs.nixlore.dev>
In-Reply-To: <194310@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#issuecomment-1266816337
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is very cool and it does stuff I didn't know about :)

Yeah I had to dive deep into the nixpkgs code to even figure out how to do some of this stuff...

Also I've moved some things around based on the output of nixpkgs-hammering, and I set `meta.broken = stdenv.isDarwin` for now until the macOS SDK bump is complete and I'll look into fixing it then

> 3. Shell completions (I tested zsh) seem to be missing for `curl-impersonate-ff` and `curl-impersonate-chrome`, but they don't seem important enough to block this.

I just added a `postInstall` hook to manually build and patch the completions for each executable and install them now (since the curl-impersonate build system does not seem to provide a way to do this and curl's makefile/perl script both assume an exe name of just `curl`)

Do completions work for you now?

> 4. The update script did not work for me on NixOS master:
>
> ```
> nixpkgs/pkgs/tools/networking/curl-impersonate# ./update.py
> Traceback (most recent call last):
>   File "/home/at/trash/nixpkgs/pkgs/tools/networking/curl-impersonate/./update.py", line 86, in <module>
>     pkgpath = findpath(attr)
>   File "/home/at/trash/nixpkgs/pkgs/tools/networking/curl-impersonate/./update.py", line 35, in findpath
>     path = json.loads(subprocess.run(
>   File "/nix/store/ay0kw1fy63pwa8n06wvm89d4p30jsajy-python3-3.10.7/lib/python3.10/subprocess.py", line 524, in run
>     raise CalledProcessError(retcode, process.args,
> subprocess.CalledProcessError: Command '['nix', '--extra-experimental-features', 'nix-command', 'eval', '--json', '.#curl-impersonate.meta.position']' returned non-zero exit status 1.
> ```
Oops I think I forgot a flag. Can you try it again with the changes I just force-pushed?
