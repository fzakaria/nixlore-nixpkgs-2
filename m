From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mosquitto: fix escaping, types, allow multiple listeners
Date: Fri, 29 Oct 2021 01:19:20 +0000
Message-ID: <121888.c954335597@nixpkgs.nixlore.dev>
In-Reply-To: <121888@nixpkgs.nixlore.dev>
References: <121888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121888#issuecomment-954335597
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

odd, this seems to work
(allows publishing messages and subscribing to topics on the broker without a password)
(on nixos-unstable without 142765)
```
services.mosquitto = {
  enable = true;
  listeners = [ {
    acl = [ "pattern readwrite #" ];
    settings.allow_anonymous = true;
  } ];
};
```
