From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] netdata: 1.36.1 -> 1.37.1
Date: Thu, 12 Jan 2023 13:48:11 +0000
Message-ID: <207270.c1380382002@nixpkgs.nixlore.dev>
In-Reply-To: <207270@nixpkgs.nixlore.dev>
References: <207270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207270#issuecomment-1380382002
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting version updates with breaking changes goes against the nixpkgs criteria for backporting so if we cannot pull only the patches in a way that make sense, our best bet is probably to:
* add a `netdata_137` attribute as you suggested
* mark the existing `netdata` attribute with `knownVulnerabilities` to indicate the issues and suggest to move to `netdata_137`

This way we have the possibility to propose a "safe" way and we do not break anything in a way that might surprise users. What do you think about this?
