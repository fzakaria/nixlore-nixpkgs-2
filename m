From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mosquitto: fix escaping, types, allow multiple listeners
Date: Thu, 28 Oct 2021 02:58:40 +0000
Message-ID: <121888.c953459668@nixpkgs.nixlore.dev>
In-Reply-To: <121888@nixpkgs.nixlore.dev>
References: <121888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121888#issuecomment-953459668
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while i'm happy the module got some attention,
i'm having some trouble figuring out how to get a working minimal config with the new module

for reference, my old minimal config
```
services.mosquitto = {
  enable = true;
  host = "0.0.0.0";
  users.evils = {
    # somehow required
    acl = [ "pattern readwrite #" ];
  };
  allowAnonymous = true;
};
```
