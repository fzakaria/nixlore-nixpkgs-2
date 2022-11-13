From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloudPackages: init
Date: Sun, 13 Nov 2022 17:59:26 +0000
Message-ID: <197373.c1312786619@nixpkgs.nixlore.dev>
In-Reply-To: <197373@nixpkgs.nixlore.dev>
References: <197373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197373#issuecomment-1312786619
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the doubled mention of the app ids if somehow required by the nextcloud module. maybe someone knows a bit cleaner or nicer syntax.

What about

```
  services.nextcloud = {
    [...]
    extraApps = with pkgs.nextcloud25Packages.apps; {
      inherit mail calendar contacts;
    };
    extraAppsEnable = true;
  };
```

?
