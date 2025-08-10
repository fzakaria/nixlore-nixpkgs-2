From: "ja1den" <ja1den@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: c++ not working in mkShell with spaces in paths
Date: Sun, 10 Aug 2025 05:28:07 +0000
Message-ID: <177952.c3172381779@nixpkgs.nixlore.dev>
In-Reply-To: <177952@nixpkgs.nixlore.dev>
References: <177952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177952#issuecomment-3172381779
X-GitHub-Login: ja1den
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible to disable setting `-rpath` using `NIX_NO_SELF_RPATH`.

For example:

```nix
pkgs.mkShell {
  # ...

  "NIX_NO_SELF_RPATH" = true;
}
```
