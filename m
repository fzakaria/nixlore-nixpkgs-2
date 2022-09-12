From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Gnome shell extension pano
Date: Mon, 12 Sep 2022 10:03:22 +0000
Message-ID: <189091.c1243505180@nixpkgs.nixlore.dev>
In-Reply-To: <189091@nixpkgs.nixlore.dev>
References: <189091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189091#issuecomment-1243505180
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm now using pano with the following overlay:

```nix
final: prev: with prev;
{
  pano = callPackage "${
    builtins.fetchTarball "https://github.com/michojel/nixpkgs/archive/gnome-shell-extension-pano.tar.gz"
  }/pkgs/desktops/gnome/extensions/pano" {};
}
```

I added `pano` to `environment.systemPackages`, but the icon of Danger Zone in settings is missing. Any ideas to fix it?

![screenshot](https://user-images.githubusercontent.com/12882091/189624871-eb2c544d-13b6-4cb6-9c5a-adaaf0a42506.png)
