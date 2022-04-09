From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: systemd service hardening
Date: Sat, 09 Apr 2022 21:14:58 +0000
Message-ID: <163030.c1094125380@nixpkgs.nixlore.dev>
In-Reply-To: <163030@nixpkgs.nixlore.dev>
References: <163030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163030#issuecomment-1094125380
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:sweat_smile: that makes a lot more sense, thanks for clearing that up!

I ran a job and it downloaded the docker image and executed it as expected.  I had to add this to my nix config, but this was also needed before my changes.

```nix
{
    systemd.services.github-runner.serviceConfig.SupplementaryGroups = [ "docker" ];
}
```
