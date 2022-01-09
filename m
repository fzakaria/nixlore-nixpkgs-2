From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {redshift,gammastep}: do not double wrap & redshift-wlr: remove
Date: Sun, 09 Jan 2022 23:41:29 +0000
Message-ID: <152137.c1008447901@nixpkgs.nixlore.dev>
In-Reply-To: <152137@nixpkgs.nixlore.dev>
References: <152137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152137#issuecomment-1008447901
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for reference for anyone else who's switching from `redshift-wlr` to `gammastep`, you'll need to specify the executable in your NixOS config:
```nix
{
  services.redshift = {
    enable = true;
    package = pkgs.gammastep;
    executable = "/bin/gammastep";
  };
}
```
