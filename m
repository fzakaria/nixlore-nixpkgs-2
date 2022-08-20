From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: do not set HARECACHE on the setup hook
Date: Sat, 20 Aug 2022 08:57:35 +0000
Message-ID: <186146.c1221262047@nixpkgs.nixlore.dev>
In-Reply-To: <186146@nixpkgs.nixlore.dev>
References: <186146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186146#issuecomment-1221262047
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds suboptimal, especially because it's completely hare-specific... Maybe set it conditionally, such that a downstream package can specify a specific value when wanted, and otherwise just create a temporary location?, e.g.

```sh
[ -n "$HARECACHE" ] || HARECACHE="$(mktemp -d)"
```
