From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AdGuardHome does not start up after updating nixpkgs to e6ab469 (2023-07-29)
Date: Sat, 23 Sep 2023 16:23:27 +0000
Message-ID: <246461.c1732357779@nixpkgs.nixlore.dev>
In-Reply-To: <246461@nixpkgs.nixlore.dev>
References: <246461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246461#issuecomment-1732357779
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has anyone figured out how to add custom filters to the nixos configuration?

When adding a custom filter through the WUI it will look in the AGH config like this:

```
user_rules:
  - '@@||domain.tld^$important'
  - ""
````

However I don't know how to recreate that in the nixos configuration file.

It did not like this:

```
            filters = [
                {   enabled = true;
                    url = "https://adguardteam.github.io/HostlistsRegistry/assets/filter_1.txt";
                    name = "AdGuard DNS filter";
                    id = 1; }
                {   enabled = true;
                    url = "https://adguardteam.github.io/HostlistsRegistry/assets/filter_2.txt";
                    name = "AdAway Default Blocklist";
                    id = 2; }
                    .....
            ];
            user_rules = [
                { '@@||domain.tld^$important'; }
                { ""; }
            ];
```
