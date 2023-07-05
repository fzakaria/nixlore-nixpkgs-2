From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud.package doesn't necessarily match nextcloud.extraApps
Date: Wed, 05 Jul 2023 13:36:30 +0000
Message-ID: <241488.c1621775219@nixpkgs.nixlore.dev>
In-Reply-To: <241488@nixpkgs.nixlore.dev>
References: <241488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241488#issuecomment-1621775219
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's nice that nextcloud could catch it at runtime but the interface could be better to avoid repating the version:

This is possible now since 67d1f272af931f6a3f3f558409031481a39beee6 (or on 23.05 c833ac37b7ab7832650039e06c759eb772621a97):

```nix
{ config, ... }: {
  services.nextcloud.extraApps = with config.services.nextcloud.package.packages.apps; {
    inherit calendar contacts;
  };
}
```

Also, when trying to install `news` on `nextcloud27` you currently get a cryptic error-message, but that basically means that `news` isn't compatible currently with `nextcloud27`. This is a known issue and a fix is awaiting a review in #239542.

> NB: Enabling redis, I've had an error about APUc not being included in php so I think there is something else wrong in the module. I am investigating.

Please file a new issue for that.
