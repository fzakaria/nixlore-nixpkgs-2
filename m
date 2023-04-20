From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: don't start until network is online
Date: Thu, 20 Apr 2023 18:27:16 +0000
Message-ID: <227271.c1516765813@nixpkgs.nixlore.dev>
In-Reply-To: <227271@nixpkgs.nixlore.dev>
References: <227271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227271#issuecomment-1516765813
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, yeah that should be an upstream bug. We should be backing off from trying to dial stuff if it fails, and only retrying more when netlink says state changes (we can't stop trying completely with heuristics like "no default route", because of machines like BGP speakers with full internet route tables that can reach the entire internet but don't have a default route :/ ).
