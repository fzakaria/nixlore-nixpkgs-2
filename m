From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pgadmin4: init
Date: Sat, 26 Feb 2022 11:31:01 +0000
Message-ID: <161521.c1052045127@nixpkgs.nixlore.dev>
In-Reply-To: <161521@nixpkgs.nixlore.dev>
References: <161521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161521#issuecomment-1052045127
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gador Running interactivly imo is not an option. Similar to archisteamfarm, they also don't allow interactive stuff afaik.

As for concerns with putting stuff into the store: Instead a password file could be specified which would get read by the service on first startup, similar to e.g. discourse [services.discourse.admin.passwordFile](https://search.nixos.org/options?channel=unstable&show=services.discourse.admin.passwordFile&from=0&size=50&sort=relevance&type=packages&query=discourse+password)

Also the config that I'm talking about is /etc/pgadmin/config_system.py, which contains stuff like the port and oauth2 config, among others, not the config database, which is something different.
