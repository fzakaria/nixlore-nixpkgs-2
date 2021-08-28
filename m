From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to install jdk in nixos/nix docker, selector 'jdk*' matches not derivations
Date: Sat, 28 Aug 2021 10:59:19 +0000
Message-ID: <133786.c907609886@nixpkgs.nixlore.dev>
In-Reply-To: <133786@nixpkgs.nixlore.dev>
References: <133786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133786#issuecomment-907609886
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for looking into this @GuillaumeDesforges , it seems that:
```bash
nix-env -iA nixos.jdk8`
```
is not working for me inside the Docker container. Maybe after `channel --update`, the name resolution isn't properly propagated in Docker.

So I've found out that to get this to work inside `Dockerfile`, you need to use the `-f` flag, hence this works:
```bash
RUN nix-env -f '<nixpkgs>' -iA jdk8
```
Sadly I do nix things more occasionally these days, so a bit rusty, should of course have thought to try this as well.
