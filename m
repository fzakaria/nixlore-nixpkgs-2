From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prowlarr: not working correctly without user
Date: Fri, 17 Mar 2023 03:00:27 +0000
Message-ID: <155475.c1473046052@nixpkgs.nixlore.dev>
In-Reply-To: <155475@nixpkgs.nixlore.dev>
References: <155475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155475#issuecomment-1473046052
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had _some_ issue with prowlarr at one point, and this solved it:
> 
> ```nix
> {
>   systemd.services.prowlarr.environment.HOME = "/var/empty";
> }
> ```
> 
> Might be the same problem, as I vaguely remember something about SSL, and this seemed to help (without needing to make prowlarr run under a "proper", non-dynamic user).
> 
> dotnet seems to not like `$HOME` being unset (which I assume is what happens when running under `DynamicUser`). Not sure why this does not happen with other *arr-s.

This is a good fix. It should be added to the NixOS module.
