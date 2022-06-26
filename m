From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n: don't build all supportedLocales by default
Date: Sun, 26 Jun 2022 13:56:55 +0000
Message-ID: <177318.c1166541099@nixpkgs.nixlore.dev>
In-Reply-To: <177318@nixpkgs.nixlore.dev>
References: <177318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177318#issuecomment-1166541099
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't this have been announced here: https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574?

Either way, wouldn't it make more sense to default to something like:
```
    supportedLocales = with config.i18n; lib.unique (
      (lib.mapAttrsToList (n: v: v + "/UTF-8")
        (lib.filterAttrs (n: v: n != "LANGUAGE") extraLocaleSettings)
      ) ++ [ (defaultLocale + "/UTF-8") ]
    );
```
