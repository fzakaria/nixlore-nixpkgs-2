From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calamares: 3.2.39 -> 3.2.42
Date: Mon, 06 Sep 2021 23:06:18 +0000
Message-ID: <136929.c913891227@nixpkgs.nixlore.dev>
In-Reply-To: <136929@nixpkgs.nixlore.dev>
References: <136929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136929#issuecomment-913891227
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how to test it. It needs some configuration to start.

I tried with this, but it still fails. https://github.com/calamares/calamares/blob/calamares/settings.conf

```
[nix-shell:~/.cache/nixpkgs-review/pr-136929]$ results/calamares/bin/calamares
01:04:29 [1]: static Calamares::Settings* Calamares::Settings::init(bool)
    ERROR: Cowardly refusing to continue startup without settings. 
     "/nix/store/2hpza7vq6m20wbmph617drrzmrb65zkv-calamares-3.2.42/etc/calamares/settings.conf" 
     "/nix/store/2hpza7vq6m20wbmph617drrzmrb65zkv-calamares-3.2.42/share/calamares/settings.conf" 
01:04:29 [1]: static Calamares::Settings* Calamares::Settings::init(bool)
    ERROR: FATAL: none of the expected configuration file paths exist. 

[nix-shell:~/.cache/nixpkgs-review/pr-136929]$ results/calamares/bin/calamares --config /home/davidak/Downloads/
01:04:23 [1]: bool CalamaresUtils::initQmlModulesDir()
    ERROR: Cowardly refusing to continue startup without a QML directory. 
     "/home/davidak/Downloads/qml" 
01:04:23 [1]: bool CalamaresUtils::initQmlModulesDir()
    ERROR: FATAL: explicitly configured application data directory is missing qml/ 
```

But the binary does not segfault or something.

```
[nix-shell:~/.cache/nixpkgs-review/pr-136929]$ results/calamares/bin/calamares --version
calamares 3.2.42
```
