From: "rimmington" <rimmington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oauth2_proxy systemd service needs dependency on network-online.target
Date: Tue, 06 Sep 2022 02:58:01 +0000
Message-ID: <188764.c1237604417@nixpkgs.nixlore.dev>
In-Reply-To: <188764@nixpkgs.nixlore.dev>
References: <188764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188764#issuecomment-1237604417
X-GitHub-Login: rimmington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving to `network-online.target` seems reasonable.

> I suspect that's because it's trying to get OIDC information from my Keycloak server, which is not fully available at that time. Unfortunately, the problem even occurs if I add `keycloak.service` to `after=` and `wants=`.

This sounds like a separate issue: the Keycloak service is considered ready before the server is available. This is a fairly common issue; perhaps look [into socket activation or the systemd readiness protocol](https://unix.stackexchange.com/questions/331693/how-can-a-systemd-service-flag-that-it-is-ready-so-that-other-services-can-wait).
