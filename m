From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add package wmderland
Date: Thu, 29 Oct 2020 23:02:30 +0000
Message-ID: <101852.r520089188@nixpkgs.nixlore.dev>
In-Reply-To: <101852@nixpkgs.nixlore.dev>
References: <101852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101852#pullrequestreview-520089188
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

1. > Before starting wmderland, EDIT your config first! Or you'll get a blackscreen

    Copying the example configuration file to `$out/share/wmderland/config` would be a good idea.

2. A simple automated test can be added.
    See `nixos/tests/i3wm.nix` for a sample test.
    ```
    { stdenv, ..., nixosTests }:
    {
      pname = "wmderland";
      ...
      passthru.tests.basic = nixosTests.wmderland;
    }
    ```

3.
    There is a sample desktop session file in the repository.

    Copying this file to `$out/share/xsessions` would allow login managers to detect the WM without having to `wmderland.enable = true;`

    This would also need `passthru.providedSessions = [ "wmderland" ];`
