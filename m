From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signald: 0.13.1 -> 0.14.1 and add service
Date: Sun, 17 Oct 2021 11:19:48 +0000
Message-ID: <139472.c945094935@nixpkgs.nixlore.dev>
In-Reply-To: <139472@nixpkgs.nixlore.dev>
References: <139472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139472#issuecomment-945094935
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, the DynamicUser approach for signald works for me when using this for mautrix-signal:

``` nix
{ mautrix-signal.serviceConfig = {
    StateDirectory = [ "signald" ];
    JoinsNamespaceOf = "signald.service";
  };
}
```
