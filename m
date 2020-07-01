From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mbim-network: init
Date: Wed, 01 Jul 2020 14:51:37 +0000
Message-ID: <91372.c652465980@nixpkgs.nixlore.dev>
In-Reply-To: <91372@nixpkgs.nixlore.dev>
References: <91372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91372#issuecomment-652465980
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd be fine with getting this finished up & merged if you're using it, but if you don't plan to use (and therefore maintain) it yourself I think its better to close it.

Will do, thanks!

> If you want to help out others, maybe add documentation on the approach you opted for instead.

Unfortunately I don't have it quite worked out yet, but it seems like something along the lines of this will make it so NM/MM only manage GSM interfaces:

```nix
    networking.networkmanager = {
      enable = false;
      dns = "none";
      unmanaged = ["*,except:type:gsm"];
    };
```

From there, I have to do some more tinkering with the CLIs. If there's a way to Nixify all of that, I'll be sure to write up a guide.
