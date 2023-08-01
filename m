From: "dmoonfire" <dmoonfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AdGuardHome does not start up after updating nixpkgs to e6ab469 (2023-07-29)
Date: Tue, 01 Aug 2023 13:44:44 +0000
Message-ID: <246461.c1660364664@nixpkgs.nixlore.dev>
In-Reply-To: <246461@nixpkgs.nixlore.dev>
References: <246461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246461#issuecomment-1660364664
X-GitHub-Login: dmoonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since there is a problem with it being out of sync, it has some similarities to nextcloud's update.

Related to the fix, I changed my setting to this:

```
services.adguardhome = {
  enable = true;
  openFirewall = true;
  allowDHCP = true;
  settings.bind_host = "0.0.0.0";
  settings.bind_port = port;

  settings = {
    # https://github.com/NixOS/nixpkgs/issues/246461
    schema_version = 20;
    test = 1;

    dns = {
      rewrites = [
        # Inwood Servers
        {
          domain = "***.home";
          answer = "***.***.***.***";
        }
      ];
    };
  };
};
```

but it produced this file:

```
bind_host: 0.0.0.0
bind_port: 3005
dns:
  rewrites:
    - answer: ***.***.***.***
      domain: ***.home
schema_version: 24
test: 1
```

This doesn't work. I noticed that `schema_version` is still 24, which seems not to fit with the suggested fix.

I did try setting mutableSettings.

```
    settings = {
      mutableSettings = false;
      schema_version = 20;
```

This is in the build output:

```
[info] AdGuard Home, version v0.107.34
[info] Upgrade yaml: 20 to 21
[info] Upgrade yaml: 21 to 22
[info] Upgrade yaml: 22 to 23
[info] Upgrade yaml: 23 to 24
```

But it still failed. I also tried added filtering...

```
    settings = {
      mutableSettings = false;
      schema_version = 24;

      dns = {
        filtering.blocked_services = [];
```

which produced this file:

```
{"bind_host":"0.0.0.0","bind_port":3005,"dns":{"filtering":{"blocked_services":[]},"rewrites":[{"answer":"***.***.***.***","domain":"***.home"}]},"mutableSettings":false,"schema_version":24}
```

which also failed to run.

(at least I know why I see yaml sometimes and json the other times. :)
