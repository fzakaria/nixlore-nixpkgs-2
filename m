From: "zhenyavinogradov" <zhenyavinogradov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DNS responses are cached
Date: Fri, 27 Aug 2021 09:19:30 +0000
Message-ID: <135888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135888
X-GitHub-Login: zhenyavinogradov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/NixOS/nixpkgs/pull/89274, NixOS uses nscd only for dispatching nss modules, and caching functionality of nscd is disabled by default. But when I run any application that resolves the same DNS name in a loop on a clean NixOS system, I observe that DNS packets are not sent on each request, they are only sent after ttl elapses. It means that other requests are served from some local cache. Only if I stop nscd service I see the packets being sent on each request.

A simple script to reproduce this: `while true; do getent ahosts github.com; sleep 1; done`

Is there some component other than nscd that does this caching, or does nscd itself needs some extra configuration to actually disable caching?

cc @flokli

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135888
