From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash: 1.3.5 -> 1.4.0
Date: Sat, 20 Feb 2021 20:24:16 +0000
Message-ID: <113818.c782744302@nixpkgs.nixlore.dev>
In-Reply-To: <113818@nixpkgs.nixlore.dev>
References: <113818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113818#issuecomment-782744302
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113818` at 6ce24f0d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- clash <https://gist.github.com/2b30ceacb8807a4e6074503b7b337068>

  2 suggestions:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/networking/clash/default.nix:18:3:
```
   |
18 |   buildFlagsArray = [
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/clash/default.nix:26:5:
```
   |
26 |     license = licenses.gpl3;
   |     ^
```
