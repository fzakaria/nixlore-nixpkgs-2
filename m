From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jack,pulseaudio: fix pulse connection to jackd service
Date: Sun, 19 Jul 2020 08:08:47 +0000
Message-ID: <93431.c660606462@nixpkgs.nixlore.dev>
In-Reply-To: <93431@nixpkgs.nixlore.dev>
References: <93431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93431#issuecomment-660606462
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @asheshambasta
> 
> > @gnidorah do you have pulseaudioFull installed?
> 
> Like `environment.systemPackages = with pkgs; [ pulseaudioFull ];`?
> It doesn't help

Good catch! Like this: 
```nix
  hardware.pulseaudio = {
    package = pkgs.pulseaudioFull;
  };
```

Now I wonder if the package should default to `pulseaudioFull` when jack is enabled.
