From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Toolbox
Date: Sat, 07 Nov 2020 23:51:19 +0000
Message-ID: <96115.c723510240@nixpkgs.nixlore.dev>
In-Reply-To: <96115@nixpkgs.nixlore.dev>
References: <96115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96115#issuecomment-723510240
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @mt-caret ,

I modified a little your nix expression https://github.com/tfmoraes/nixoscfg/blob/main/overlays/pkgs/toolbox/default.nix

I added a patch to check if `/mtn` exists (it not exists in my system for instance). I also changed to copy `profile.d/toolbox.sh` to `$out/share/profile.d/toolbox.sh` and it's mapping this file inside the container.

I'm having the same error. So I tried to start the container using podman, this way:

```
❯ podman start  --interactive  -a  fedora-toolbox-33                                                                                                                                                        
WARN[0000] cannot toggle freezer: cgroups not configured for container 
WARN[0000] lstat : no such file or directory            
standard_init_linux.go:219: exec user process caused: no such file or directory
```

Maybe the problem now is because o cgroups. I don't now.
