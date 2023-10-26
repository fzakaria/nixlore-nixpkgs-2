From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 26 Oct 2023 20:01:15 +0000
Message-ID: <216245.c1781816094@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1781816094
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deleted the original commit to better clarify, sorry to bother! I may have possibly figured out why `howdy-gtk` was throwing those segmentation faults that was found earlier. Was going through the what it line it was talking about, I noticed it was talking about the `howdy-gtk-wrapped` file that gets created as one of the resultant objects that got created during the build, which its contents are this
```
#!/nix/store/lf0wpjrj8yx4gsmw2s3xfl58ixmqk8qa-bash-5.2-p15/bin/sh

env python3 "/nix/store/1vaka0ilx6hr02f7iani3mz5y7m3jbin-howdy-unstable-2023-09-14/lib/howdy-gtk/init.py" "$@"
```
and this matches up to the [`howdy.in` file on the package repo](https://github.com/boltgolt/howdy/blob/beta/howdy/src/bin/howdy.in#L3) and [`init.py` is like this](https://github.com/boltgolt/howdy/blob/beta/howdy-gtk/src/init.py). So my immediate thought is to go and run that command its linking to, which I did so and it immediately error-ed out saying it's missing a couple of modules (`ModuleNotFoundError: No module named 'gi'` and `ModuleNotFoundError: No module named 'elevate'` after I installed the package that contains the gi module). I did some digging and found out that these modules are under `pygobject3` and `elevate` respectively. And this seems to at least make it not error about those missing modules but since I have run `howdy-gtk` as sudo, it doesn't pick up those packages. So `pygobject3` and `elevate` need to be added into the `nativeBuildInputs` for howdy.

I have no idea if this will actually fix the segmentation fault but this is a start to at least be able to figure out what could possibly be causing it.

--Edit--
And if that doesn't fix it, then I suggestion just putting that on the back burner and adding the core components of the package into  upstream so at least the package can be used for the mean time. This could possibly require some help from the package's developer themselves 🤔 


@fufexan
