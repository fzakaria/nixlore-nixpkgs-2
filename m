From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/acme: Backport account rate limit fixes and tmpfile removal
Date: Sun, 14 Feb 2021 13:25:24 +0000
Message-ID: <112145.c778777656@nixpkgs.nixlore.dev>
In-Reply-To: <112145@nixpkgs.nixlore.dev>
References: <112145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112145#issuecomment-778777656
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was somehow a breaking change:
```
Feb 14 04:44:24 blitiri systemd[1]: Starting Renew ACME certificate for bitwarden.xlumurb.eu...
Feb 14 04:44:24 blitiri acme-bitwarden.xlumurb.eu-start[16084]: + mkdir -p /var/lib/acme/acme-challenge/.well-known/acme-challenge
Feb 14 04:44:24 blitiri acme-bitwarden.xlumurb.eu-start[16084]: + chown acme:nginx /var/lib/acme/acme-challenge/.well-known /var/lib/acme/acme-challenge/.well-known/acme-challenge
Feb 14 04:44:24 blitiri systemd[1]: acme-bitwarden.xlumurb.eu.service: Main process exited, code=exited, status=1/FAILURE
Feb 14 04:44:25 blitiri acme-bitwarden.xlumurb.eu-start[16086]: chown: changing ownership of '/var/lib/acme/acme-challenge/.well-known': Operation not permitted
Feb 14 04:44:24 blitiri systemd[1]: acme-bitwarden.xlumurb.eu.service: Failed with result 'exit-code'.
Feb 14 04:44:24 blitiri systemd[1]: Failed to start Renew ACME certificate for bitwarden.xlumurb.eu.
```


```
#  tree -augp /var/lib/acme/acme-challenge/
/var/lib/acme/acme-challenge/
└── [drwxr-xr-x root     root    ]  .well-known
    └── [drwxr-xr-x acme     nginx   ]  acme-challenge
```
Removing /var/lib/acme/acme-challenge/ does not help.
