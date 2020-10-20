From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/acme: order after nss-lookup.target
Date: Tue, 20 Oct 2020 19:09:22 +0000
Message-ID: <99901.c713078337@nixpkgs.nixlore.dev>
In-Reply-To: <99901@nixpkgs.nixlore.dev>
References: <99901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99901#issuecomment-713078337
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still regularly seeing errors like the one below on 20.09, even with this change.

```
After=network.target network-online.target acme-fixperms.service nss-lookup.target acme-selfsigned-helios.lossy.network.service
```

```
Oct 20 21:05:04 helios acme-helios.lossy.network-start[9096]: 2020/10/20 21:05:04 Could not create client: get directory at 'https://acme-v02.api.letsencrypt.org/directory': Get "https://acme-v02.api.letsencrypt.org/directory": dial tcp: lookup acme-v02.api.letsencrypt.org: device or resource busy
```
