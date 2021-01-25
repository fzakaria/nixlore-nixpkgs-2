From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: service.uwsgi not creating runDir directory
Date: Mon, 25 Jan 2021 06:20:51 +0000
Message-ID: <110691.c766574501@nixpkgs.nixlore.dev>
In-Reply-To: <110691@nixpkgs.nixlore.dev>
References: <110691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110691#issuecomment-766574501
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have `runDir` set, and still the directory isn't created. This seems relevant from the file: https://github.com/NixOS/nixpkgs/blob/aa8868c7cca8d30706a68a876d048968c83e1cf1/nixos/modules/services/web-servers/uwsgi.nix#L195-L197

But there the condition is that if `runDir` is NOT the default, then that is done.

Could you point where the directory is created if the value of `runDir` is left as the default value? I can't find that..

But anyway, it would be nice if the directory was created similarly whatever value `runDir` has.

Before the latest updates in the file, there was this section: https://github.com/NixOS/nixpkgs/blob/b96a4dcc6079e9c7ea94f9f06b7399a4e10a9e05/nixos/modules/services/web-servers/uwsgi.nix#L154-L157

I wonder why it was removed..? It seems it was exactly what I'd hope for. Or maybe set the directory permissions as `chmod 775 ${cfg.runDir}` too. But I suppose there has been some reason to remove it?

My config is basically this:
```nix
services.uwsgi = {
  enable = true;
  user = "nginx";
  group = "nginx";
  plugins = [ "python3" ];
  instance = {
    type = "emperor";
    vassals = {
      foobar = {
        type = "normal";
        socket = "${config.services.uwsgi.runDir}/foobar.sock";
        ...
      };
    };
  };
};
```
