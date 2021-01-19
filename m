From: "puckipedia" <puckipedia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haste-client: Init at 0.2.3
Date: Tue, 19 Jan 2021 18:24:58 +0000
Message-ID: <96536.c763033500@nixpkgs.nixlore.dev>
In-Reply-To: <96536@nixpkgs.nixlore.dev>
References: <96536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96536#issuecomment-763033500
X-GitHub-Login: puckipedia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the issue is the use of the `bundlerEnv` as a propagated build input, which no other package does. I believe it should be replaced with a `bundlerApp` usage, which seems to be what @SCOTT-HAMILTON intended, without silently breaking a piece of infrastructure way higher up.
