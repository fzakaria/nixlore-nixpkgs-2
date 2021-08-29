From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Gnome: Add appstream refresh so new apps are picked up
Date: Sun, 29 Aug 2021 14:08:00 +0000
Message-ID: <129907.c907797643@nixpkgs.nixlore.dev>
In-Reply-To: <129907@nixpkgs.nixlore.dev>
References: <129907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129907#issuecomment-907797643
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was not able to make this fix work on `nixos-unstable` (GNOME 40). I tried adding `qalculate-gtk` to `environment.systemPackages` and the code from this PR to my NixOS configuration but Shell still did not list _Qalculate!_ (the package contains both desktop and appstream file).

I also tried to trigger GNOME Shell reload locally but it does not seem to do anything with the cache either:

```ShellSession
$ nix shell -f . appstream -c sudo --preserve-env appstreamcli refresh-cache --force
AppStream cache update completed successfully.
$ nix shell -f . appstream -c appstreamcli status
AppStream Status:
Version: 0.14.4

Distribution metadata:
 /usr/share/app-info
  - Empty.

 /var/lib/app-info
  - Empty.

 /var/cache/app-info
  - Empty.

Metainfo files:
  - Empty.

Summary:
We have information on 0 software components.
```
