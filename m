From: "jarjee" <jarjee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker fails to run containers
Date: Thu, 03 Aug 2023 06:35:06 +0000
Message-ID: <244159.c1663373026@nixpkgs.nixlore.dev>
In-Reply-To: <244159@nixpkgs.nixlore.dev>
References: <244159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244159#issuecomment-1663373026
X-GitHub-Login: jarjee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For compose please see and test #245782.
> 
> Note the issue also likely exist for buildx, the corresponding upstream PR is [docker/buildx#1953](https://github.com/docker/buildx/pull/1953) Feel free to take a look, I will not have time to deal with it before this week end.

Now that this has been merged into 23.05, I did a rebuild and this fixed my devcontainers, thank you for the patch.


> > That is working for me (not using flake) nixos-version: 23.05.2274.6dc93f0daec
> 
> My version is still 23.05.2162.6da4bc6cb07 - how can I upgrade? (I'm newbie on NixOS)

It depends on how you've set up your system, but I'm assuming you're not using flakes.

```bash
sudo nixos-rebuild switch --upgrade
```
You can also check how to update & manage channels in the [NixOS Manual](https://nixos.org/manual/nixos/stable/#sec-upgrading) (for the inevitable 23.11 release)
