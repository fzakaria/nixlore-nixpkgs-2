From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bacula: systemd unit for bacula fights over permissions for /var/lib/bacula
Date: Wed, 27 May 2020 22:32:17 +0000
Message-ID: <89057.c634978479@nixpkgs.nixlore.dev>
In-Reply-To: <89057@nixpkgs.nixlore.dev>
References: <89057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89057#issuecomment-634978479
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI - I can workaround with:
```
systemd.services.bacula-dir.serviceConfig.StateDirectory = pkgs.lib.mkForce "baculax";
```
(That causes systemd to create and manage /var/lib/baculax)
(I will likely have to also write similar lines for the other bacula service modules (not there yet))
