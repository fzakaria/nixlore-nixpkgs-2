From: "JonathanLorimer" <JonathanLorimer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] obs-studio: add plugin wrapper
Date: Sat, 26 Jun 2021 18:39:22 +0000
Message-ID: <125308.c869044793@nixpkgs.nixlore.dev>
In-Reply-To: <125308@nixpkgs.nixlore.dev>
References: <125308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125308#issuecomment-869044793
X-GitHub-Login: JonathanLorimer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, figured out that is definitely not how to do it. Looks like you just call the `wrapOBS` function where you want OBS? It would be nice to have some documentation on how to use this with home-manager. I tried this but it didn't work:
```nix
      obs-studio = {
        enable = true;
        package = pkgs.wrapOBS {
          plugins = with pkgs.obs-studio-plugins; [ wlrobs ];
        };
        plugins = with pkgs.obs-studio-plugins; [ wlrobs ];
      };
```

I am happy to write up the documentation, but am a bit unsure what the correct solution is. The relevant home-manager docs are [here](https://rycee.gitlab.io/home-manager/options.html#opt-programs.obs-studio.enable)
