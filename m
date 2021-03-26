From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tex-match: init at 1.2.0
Date: Fri, 26 Mar 2021 13:34:08 +0000
Message-ID: <117545.c808224208@nixpkgs.nixlore.dev>
In-Reply-To: <117545@nixpkgs.nixlore.dev>
References: <117545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117545#issuecomment-808224208
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The suggestion for `libiconv` came from a duplicate PR for uwuify. I'll review both packages on my systems after work and let you know if they work.

You also need to add both packages (in the same commit that contains their respective `default.nix`) to `pkgs/top-level/all-packages.nix` for them to be usable. It's sorted roughly by type of application (comments throughout starting with `###`), then roughly alphabetically within those sections. Example addition:
```nix
  uwuify = callPackage ../tools/text/uwuify { };
```
