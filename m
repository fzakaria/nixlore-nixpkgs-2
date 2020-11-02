From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wrap neovim but without its configuration file
Date: Mon, 02 Nov 2020 15:26:36 +0000
Message-ID: <101265.c720540919@nixpkgs.nixlore.dev>
In-Reply-To: <101265@nixpkgs.nixlore.dev>
References: <101265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101265#issuecomment-720540919
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto seems like nodejs plugin is broken now, my overlay enables nodejs and disables ruby:

```
self: super: {
  neovim = super.neovim.override {
    extraPython3Packages = (ps: [ps.pythonPackages.jedi]);
    withNodeJs = true;
    withRuby = false;
  };
}
```

I get opposite effect, bin contains ruby host prog but no nodejs

```
❯ ls -la /nix/store/y05mzgy7lzkjxvvh73n1pym03dc4qvk5-neovim-0.4.4/bin/
total 24
dr-xr-xr-x  6 wtf  admin  192 Jan  1  1970 .
dr-xr-xr-x  5 wtf  admin  160 Jan  1  1970 ..
-r-xr-xr-x  1 wtf  admin  749 Jan  1  1970 nvim
-r-xr-xr-x  1 wtf  admin  175 Jan  1  1970 nvim-python
-r-xr-xr-x  1 wtf  admin  176 Jan  1  1970 nvim-python3
lrwxr-xr-x  1 wtf  admin   80 Jan  1  1970 nvim-ruby -> /nix/store/yhy98cq45c2fijax5kd5y1xiagsfg467-neovim-ruby-env/bin/neovim-ruby-host
```
