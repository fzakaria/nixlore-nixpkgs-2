From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WeeChat scripts not found
Date: Thu, 04 Jun 2020 22:13:27 +0000
Message-ID: <89499.c639146071@nixpkgs.nixlore.dev>
In-Reply-To: <89499@nixpkgs.nixlore.dev>
References: <89499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89499#issuecomment-639146071
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just did a brief check in my nixpkgs checkout with an expression like this:
``` nix
with import ./. { };
weechat.override {
  configure = {availablePlugins, ...}: {
    scripts = with pkgs.weechatScripts; [
      weechat-matrix
      wee-slack
    ];
    plugins = builtins.attrValues availablePlugins;
  };
}
```
The `wee-slack` module seems to load fine, but the `weechat-matrix` module isn't and WeeChat reports the following error:
```
         │00:10:52     | python: loading script "/nix/store/bq3nwr9bg52lilbja6s4h2nkhzwj0n97-python3.7-weechat-matrix-0.1.0/share/matrix.py"
         │00:10:52     | python: stdout/stderr (?): Traceback (most recent call last):
         │00:10:52     | python: stdout/stderr (?):   File "/nix/store/bq3nwr9bg52lilbja6s4h2nkhzwj0n97-python3.7-weechat-matrix-0.1.0/share/matrix.py", line 41, in <module>
         │00:10:52     | python: stdout/stderr (?):     import logbook
         │00:10:52     | python: stdout/stderr (?): ModuleNotFoundError: No module named 'logbook'
         │00:10:52 =!= | python: unable to parse file "/nix/store/bq3nwr9bg52lilbja6s4h2nkhzwj0n97-python3.7-weechat-matrix-0.1.0/share/matrix.py"
```
I assume that the `weechat-matrix` bridge contains e.g. an incomplete wrapper. ccing maintainers @tilpner @emilazy
