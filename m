From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: refactor zones from a list to attrset
Date: Sun, 06 Jun 2021 15:41:59 +0000
Message-ID: <121172.c855418784@nixpkgs.nixlore.dev>
In-Reply-To: <121172@nixpkgs.nixlore.dev>
References: <121172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121172#issuecomment-855418784
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil @eyJhb This doesn't seem to work for me. I'm trying to do on ~21.05~ 20.09:

```nix
{
  services.bind = {
    enable = true;
    zones = {
      "nh2.me" = {
        file = "/var/db/bind/nh2.me";
        master = true;
        extraConfig = "";
      };
    };
  };
}
```

but I get:

```
while evaluating 'concatMapStrings' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings.nix:31:25, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/networking/bind.nix:35:10:
value is a set while a list was expected, at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings.nix:31:46
```

Am I using it wrong?
