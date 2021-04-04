From: "ooesili" <ooesili@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord silently fails to open links in firefox
Date: Sun, 04 Apr 2021 00:01:31 +0000
Message-ID: <118432.c812943978@nixpkgs.nixlore.dev>
In-Reply-To: <118432@nixpkgs.nixlore.dev>
References: <118432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118432#issuecomment-812943978
X-GitHub-Login: ooesili
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's a wrapper to `firefox` that appends to `LD_LIBRARY_PATH`, shouldn't it prepend instead?
> 
> https://github.com/NixOS/nixpkgs/blob/42a03e4728fc05cb9f123057670e41967f628360/pkgs/applications/networking/browsers/firefox/wrapper.nix#L124

I think you're right about this. I dug through the commit history for that `wrapper.nix` file and it doesn't look like there was any particular reason for using `--suffix` over `--prefix`. I also noticed that `--prefix` is used in most derivations in this repo, so it's probably a safe bet.

```
nixpkgs $ rg -- '--suffix LD_LIBRARY_PATH' | wc -l
19
nixpkgs $ rg -- '--prefix LD_LIBRARY_PATH' | wc -l
179
```

I'll make a PR if a contributor can give me a 👍🏻 on the approach. The firefox derivation scares me a little bit and I'm not sure what consequences that change might have.
