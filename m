From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: INI format doesn't support nested sections
Date: Sun, 06 Oct 2024 14:56:25 +0000
Message-ID: <197598.c2395469181@nixpkgs.nixlore.dev>
In-Reply-To: <197598@nixpkgs.nixlore.dev>
References: <197598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197598#issuecomment-2395469181
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 iunno looks like `toml` to me

```
nix-repl> settings = { "mediagoblin.plugins.basic_auth" = [{ }]; }

nix-repl> :b (pkgs.formats.toml { }).generate "settings.conf" settings

This derivation produced the following outputs:
  out -> /nix/store/2ckiw11c12r11plc3hx1cypkxizfdghw-settings.conf
[1 built, 0.0 MiB DL]
```
```
aaron@framework ~> cat nix/store/2ckiw11c12r11plc3hx1cypkxizfdghw-settings.conf
[["mediagoblin.plugins.basic_auth"]]
```

maybe easier to wrangle it that way?
