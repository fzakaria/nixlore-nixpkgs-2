From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Mon, 14 Sep 2020 16:49:00 +0000
Message-ID: <91121.c692180005@nixpkgs.nixlore.dev>
In-Reply-To: <91121@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#issuecomment-692180005
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While switching a few of my systems to 20.09-alpha I experienced some weird behavior with this module:

apparently my network crashed during a deploy (most likely **not** related to this change) and then I got the following error in my journald for each `acme-<domain>.service`:
```
Sep 12 17:58:47 horst acme-<domain>-start[10440]: 2020/09/12 17:58:47 Could not create client: get directory at 'https://acme-v02.api.letsencrypt.org/directory': Get "https://acme-v02.api.letsencrypt.org/directory": dial tcp: lookup acme-v02.api.letsencrypt.org: device or resource busy
```
Whenever I performed a retry with `systemctl restart acme-<domain>.service` (even after a reboot) I got the following error:
```
Sep 12 17:59:54 horst systemd[1]: Starting Renew ACME certificate for <domain>...
Sep 12 17:59:55 horst acme-<domain>-start[1043]: 2020/09/12 17:59:55 [INFO] [<domain>] acme: Obtaining bundled SAN certificate
Sep 12 17:59:56 horst acme-<domain>-start[1043]: 2020/09/12 17:59:56 Could not obtain certificates:
Sep 12 17:59:56 horst acme-<domain>-start[1043]:         acme: error: 400 :: POST :: https://acme-v02.api.letsencrypt.org/acme/new-order :: urn:ietf:params:acme:error:malformed :: JWS verification error, url:
Sep 12 17:59:56 horst systemd[1]: acme-<domain>.service: Main process exited, code=exited, status=1/FAILURE
Sep 12 17:59:56 horst systemd[1]: acme-<domain>.service: Failed with result 'exit-code'.
Sep 12 17:59:56 horst systemd[1]: Failed to start Renew ACME certificate for <domain>.
```
This could be fixed by (1) erasing the existing account with `mv /var/lib/acme/.lego/accounts/<hash> /var/lib/acme/.lego/accounts/<hash>.bak` and (2) recreating the tmpfiles with `systemd-tmpfiles --create`. With this change, my LE account got recreated and since then my ACME cert renewal works fine.

Tbh I don't know the code enough to understand what *exactly* went wrong which is why I'm posting this observation here. We may want to document this in our manual (or catch this issue if possible in our code), but not sure if any of those suggestions is a good idea.
