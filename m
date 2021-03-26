From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kodi plugin inputstream-adaptive - cannot be found by Search
Date: Fri, 26 Mar 2021 12:23:25 +0000
Message-ID: <117576.c808174805@nixpkgs.nixlore.dev>
In-Reply-To: <117576@nixpkgs.nixlore.dev>
References: <117576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117576#issuecomment-808174805
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nesnera I'm sorry but I'm not a `home-manager` user so I don't understand the what channel you are on from the output you provided. Are you installing `kodi` from the `20.09` stable branch, or from unstable? Which version of `kodi` are you running?

The `kodi` package and package set was recently rewritten for the release of `kodi 19.x` so on unstable you can do this now:
```
# install inputstream-adaptive plugin
environment.systemPackages = with pkgs; [
  (kodi.withPackages (p: with p; [ inputstream-adaptive ]))
];
```

Or maybe you just want the `netflix` plugin:
```
# install netflix plugin, as well as inputstream-adaptive which is a dependency
environment.systemPackages = with pkgs; [
  (kodi.withPackages (p: with p; [ netflix ]))
];
```
