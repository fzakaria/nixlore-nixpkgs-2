From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] beets: major refactoring
Date: Sun, 08 May 2022 20:46:08 +0000
Message-ID: <172032.c1120484325@nixpkgs.nixlore.dev>
In-Reply-To: <172032@nixpkgs.nixlore.dev>
References: <172032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172032#issuecomment-1120484325
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar 

Something like:
```
beets.override { 
  pluginOverrides = { 
    extrafiles = {
      enable = true;
      propagatedBuildInputs = [ beetsPackages.beets-extrafiles ];
    };
    convert.enable = false;
  };
}
```
