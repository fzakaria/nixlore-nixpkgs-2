From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dual-function-keys: init at 1.1.0
Date: Fri, 25 Sep 2020 03:04:26 +0000
Message-ID: <94097.c698694176@nixpkgs.nixlore.dev>
In-Reply-To: <94097@nixpkgs.nixlore.dev>
References: <94097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94097#issuecomment-698694176
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Say you have a overlay.nix:

```nix
self: super:
{
  interception-tools-plugins = {
    dual-function-keys = super.callPackage /path/to/dual-function-keys.nix { };
  };
}
```

In your nixos configuration.nix:

```nix
{
  nixpkgs.overlays = [
    (import /path/to/overlay.nix)
  ];
  services.interception-tools = {
    enable = true;
    plugins = [ pkgs.interception-tools-plugins.dual-function-keys ];
    udevmonConfig = "...";
  }
}
```
