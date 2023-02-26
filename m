From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libX11 1.8.3 breaks video rendering in some games, please patch/upgrade
Date: Sun, 26 Feb 2023 11:36:18 +0000
Message-ID: <217237.c1445337961@nixpkgs.nixlore.dev>
In-Reply-To: <217237@nixpkgs.nixlore.dev>
References: <217237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217237#issuecomment-1445337961
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had no success fully building my system by just overriding my configuration with the new version of libX11. It rebuilds too many things, and some things didn't even build correctly against the new version. By far, it was easier to pin my system to https://github.com/NixOS/nixpkgs/commit/09e298dc8ef984f8b604bf74e26794c4018aec10 as suggested above. I had to remove (until unstable channel catches up) some software which also didn't build from staging-next to make this go through.

Concretely, in my `flake.nix`:

```
{
  inputs = {
    # Picking commit from staging-next containing newer libX11 (> 1.8.3)
    nixpkgs.url = "github:NixOS/nixpkgs?rev=09e298dc8ef984f8b604bf74e26794c4018aec10";
    ...
```
