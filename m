From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.withings-api: init at 2.4.0
Date: Sun, 16 Oct 2022 19:33:50 +0000
Message-ID: <196312.c1280038568@nixpkgs.nixlore.dev>
In-Reply-To: <196312@nixpkgs.nixlore.dev>
References: <196312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196312#issuecomment-1280038568
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's try and drop the `requests-oauth` dependency, as I believe it is unused.

```nix
  postPatch = ''
    sed -i '/requests-oauth =/d' pyproject.toml # unused
  '';
```
