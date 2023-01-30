From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] syncthing: add support for untrusted devices
Date: Mon, 30 Jan 2023 12:57:19 +0000
Message-ID: <205653.c1408585792@nixpkgs.nixlore.dev>
In-Reply-To: <205653@nixpkgs.nixlore.dev>
References: <205653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205653#issuecomment-1408585792
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know it would break a lot of existing configurations, but wouldn't it be nice to turn `services.syncthing.folders.<name>.devices` into an attrset?

This way the configuration would look like:
```nix
{
  services.syncthing.folders = {
    foo = {
      path = "/var/lib/syncthing/foo";
      devices = {
        "b" = {};
        "c" = {};
      };
    };
    bar = {
      path = "/var/lib/syncthing/bar";
      devices = {
        "c".encryptionPasswordFile = "${testPasswordFile}";
      };
    };
  };       
}
```
To make it backwards compatible or nice for the folder `foo` it could also support both a list and an attrset.
