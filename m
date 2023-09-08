From: "gray-heron" <gray-heron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] NixOS `networking.nat`: only port-forward traffic destined for externalIP
Date: Fri, 08 Sep 2023 12:30:23 +0000
Message-ID: <254025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254025
X-GitHub-Login: gray-heron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

[networking.nat.externalIP](https://search.nixos.org/options?channel=23.05&size=50&sort=relevance&type=packages&query=externalIP) option allows to specify the exact external address to be used for NAT. This is particularly useful, if there are multiple IP addresses associated with one `networking.nat.externalInterface`.

However, before this change, even if `externalIP` was set, packets destined for *other* IP addresses on the `externalInterface` would still be captured, making it impossible to host services bound to IP addresses not meant for NAT.

## Things done

- [x] Thoroughly tested behaviour both with `externalIP` set and unset.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/254025
base-commit: e55b4c1ec75d032bbe0d28f70260fbdb3f7fbbe5
