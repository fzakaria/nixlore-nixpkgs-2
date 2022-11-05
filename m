From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] stellarium: 1.0 -> 1.1
Date: Sat, 05 Nov 2022 12:37:14 +0000
Message-ID: <199530.c1304538851@nixpkgs.nixlore.dev>
In-Reply-To: <199530@nixpkgs.nixlore.dev>
References: <199530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199530#issuecomment-1304538851
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for updating the pr to build with Qt 6. Should we add `qtwayland` as `buildInput` for wayland support?

On startup `stellarium` doesn't seem to find any time zones, as i get ~25.000 lines like
```shell
StelLocationMgr::loadCitiesBin(): TimeZone for  "Berlin"  not found:  "Europe/Berlin"
StelLocationMgr::loadCitiesBin(): TimeZone for  "Bermejo"  not found:  "America/La_Paz"
StelLocationMgr::loadCitiesBin(): TimeZone for  "Bermeo"  not found:  "Europe/Madrid"
StelLocationMgr::loadCitiesBin(): TimeZone for  "Bern"  not found:  "Europe/Zurich"
StelLocationMgr::loadCitiesBin(): TimeZone for  "Bernau bei Berlin"  not found:  "Europe/Berlin"
```
and dozens of
```shell
Invalid timezone:  "Europe/Berlin"
Invalid timezone:  "Europe/Berlin"
Invalid timezone:  "Europe/Berlin"
Invalid timezone:  "Europe/Berlin"
```
I'm not sure if this is related to packaging or an upstream bug.
