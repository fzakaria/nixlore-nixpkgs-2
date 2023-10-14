From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipse: 2023-06 -> 2023-09
Date: Sat, 14 Oct 2023 14:51:10 +0000
Message-ID: <258421.r1678154604@nixpkgs.nixlore.dev>
In-Reply-To: <258421@nixpkgs.nixlore.dev>
References: <258421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258421#pullrequestreview-1678154604
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> someone else will need to test on `aarch64`

Can't `nixpkgs-review` on the hardware in question, but I built all of the updated eclipses on aarch64-linux. I also tested launching `eclipses.eclipse-cpp`, `eclipses.eclipse-java` and
```nix
eclipses.eclipseWithPlugins {
  eclipse = eclipses.eclipse-sdk;
  plugins = with eclipses.plugins; [
    cdt
  ];
};
```
and they all work. LGTM.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
