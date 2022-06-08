From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Bad file descriptor" and "Too many open files"
Date: Wed, 08 Jun 2022 08:53:07 +0000
Message-ID: <101459.c1149643315@nixpkgs.nixlore.dev>
In-Reply-To: <101459@nixpkgs.nixlore.dev>
References: <101459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101459#issuecomment-1149643315
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this today during a `nixops` deployment (deplyoying and deployed machines are both NixOS 21.11):

```
example-worker-1......> copying path '/nix/store/3js38vjcks04xpdmwzz22rxn5k62cgjf-python3.9-zope.testing-4.9' from 'http://nixos-cache.example.com'...
example-worker-1......> creating file '/nix/store/3js38vjcks04xpdmwzz22rxn5k62cgjf-python3.9-zope.testing-4.9/lib/python3.9/site-packages/zope/testing/__pycache__/__init__.cpython-39.pyc': Too many open files
example-worker-1......> copying path '/nix/store/5a4swf17523g4v41w067gg97mm40cinm-dbus-1.12.20-lib' from 'http://nixos-cache.example.com'...
example-worker-1......> warning: unable to download 'http://cache.nixos.org/3js38vjcks04xpdmwzz22rxn5k62cgjf.narinfo': Couldn't resolve host name (6); retrying in 265 ms
example-worker-1......> warning: unable to download 'http://cache.nixos.org/3js38vjcks04xpdmwzz22rxn5k62cgjf.narinfo': Couldn't resolve host name (6); retrying in 534 ms
example-worker-1......> warning: unable to download 'http://cache.nixos.org/3js38vjcks04xpdmwzz22rxn5k62cgjf.narinfo': Couldn't resolve host name (6); retrying in 1111 ms
example-worker-1......> warning: unable to download 'http://cache.nixos.org/3js38vjcks04xpdmwzz22rxn5k62cgjf.narinfo': Couldn't resolve host name (6); retrying in 2181 ms
example-worker-1......> creating file '/nix/store/5a4swf17523g4v41w067gg97mm40cinm-dbus-1.12.20-lib/bin/dbus-launch': Too many open files
example-worker-1......> copying path '/nix/store/kqr525b69pq0kvsa53576mwb8xdjf8pi-libusb-1.0.23' from 'http://nixos-cache.example.com'...
example-worker-1......> copying path '/nix/store/s68ma0q8sr8gmpfwjjj91j41rwsyny5z-polkit-0.116' from 'http://nixos-cache.example.com'...
example-worker-1......> opening lock file '/nix/store/kqr525b69pq0kvsa53576mwb8xdjf8pi-libusb-1.0.23.lock': Too many open files
example-worker-1......> opening lock file '/nix/store/s68ma0q8sr8gmpfwjjj91j41rwsyny5z-polkit-0.116.lock': Too many open files
example-worker-1......> copying path '/nix/store/5a4swf17523g4v41w067gg97mm40cinm-dbus-1.12.20-lib' from 'http://cache.nixos.org'...
example-worker-1......> copying path '/nix/store/3js38vjcks04xpdmwzz22rxn5k62cgjf-python3.9-zope.testing-4.9' from 'http://cache.nixos.org'...
example-worker-1......> opening directory '/nix/store/5a4swf17523g4v41w067gg97mm40cinm-dbus-1.12.20-lib': Too many open files
example-worker-1......> warning: build of ...lots of stuff... failed
```

After this `nixops` immediately just continues with

```
example-worker-1......> copying 339 paths...
```

despite the failure.

https://discourse.nixos.org/t/bad-file-descriptor-during-nix-build-at-clean-git-nix-33-11/18848/2 says

> So this appears to be from corrupt cache or download. Bad file descriptor error in this case most likely due to corrupt download of the cache.

Not sure what is going on.
