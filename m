From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: INI format doesn't support nested sections
Date: Thu, 29 Jan 2026 17:02:50 +0000
Message-ID: <197598.c3819006820@nixpkgs.nixlore.dev>
In-Reply-To: <197598@nixpkgs.nixlore.dev>
References: <197598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197598#issuecomment-3819006820
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need to generate this: https://git.sr.ht/~mediagoblin/mediagoblin/tree/master/item/mediagoblin.example.ini#L83-85

which I do not think is possible:

```
nix-repl> settings = { plugins = [ { mediagoblin.plugins.geolocation = [{ test = "bla"; }]; } ]; }

nix-repl> :b (pkgs.formats.toml { }).generate "settings.conf" settings
settings.conf>

This derivation produced the following outputs:
  out -> /nix/store/hfmqcmfcy9khq4bki5lyrfc3mx4jqq64-settings.conf

 ➜ cat /nix/store/hfmqcmfcy9khq4bki5lyrfc3mx4jqq64-settings.conf
[[plugins]]
[[plugins.mediagoblin.plugins.geolocation]]
test = "bla"
```
