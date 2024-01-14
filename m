From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: genymotion failed to start
Date: Sun, 14 Jan 2024 21:55:34 +0000
Message-ID: <226867.c1891083459@nixpkgs.nixlore.dev>
In-Reply-To: <226867@nixpkgs.nixlore.dev>
References: <226867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226867#issuecomment-1891083459
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's weird, I believe you should open a new issue yes @Casul51, however I'm not sure if including `pixman` as a dependency in the derivation of `genymotion` might fix your issue : 

Running `nix-locate  lib/libpixman-1.so | rg ^pixman`  outputs : 
```
pixman.out                                            0 s /nix/store/rzn5flsdacqg65frd7wljq9wdk3n2yln-pixman-0.42.2/lib/libpixman-1.so
pixman.out                                            0 s /nix/store/rzn5flsdacqg65frd7wljq9wdk3n2yln-pixman-0.42.2/lib/libpixman-1.so.0
pixman.out                                      752,528 x /nix/store/rzn5flsdacqg65frd7wljq9wdk3n2yln-pixman-0.42.2/lib/libpixman-1.so.0.42.2
```
