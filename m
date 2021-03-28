From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] locate.nix: write /etc/updatedb.conf
Date: Sun, 28 Mar 2021 20:14:00 +0000
Message-ID: <117890.c808952699@nixpkgs.nixlore.dev>
In-Reply-To: <117890@nixpkgs.nixlore.dev>
References: <117890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117890#issuecomment-808952699
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `pkgs.findutils` ignores `/etc/updatedb.conf`
> 
> How is this related?

`locate.nix` allows both packages to provide `bin/locate` and `bin/updatedb`

```nix
{
  services.locate.locate = pkgs.findutils; # use gnu findutils
  services.locate.locate = pkgs.mlocate; # use mlocate from redhat at https://pagure.io/mlocate
}
```

`pkgs.findutils` ignores `/etc/updatedb.conf` and has less/other CLI options
