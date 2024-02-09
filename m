From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.gitlab-runner.services.<name>.preBuildScript not usable for container runners
Date: Fri, 09 Feb 2024 01:44:37 +0000
Message-ID: <214323.c1935213333@nixpkgs.nixlore.dev>
In-Reply-To: <214323@nixpkgs.nixlore.dev>
References: <214323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214323#issuecomment-1935213333
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A path to a script should be valid as a "command." I think the problem is your script path is not available inside the container.  You could try mounting the host's nix store in your runner service.
```nix
dockerVolumes = [
   "/nix/store:/nix/store:ro"
]
```
