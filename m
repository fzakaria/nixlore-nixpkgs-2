From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: build with multipath tcp support
Date: Thu, 07 Jan 2021 11:00:14 +0000
Message-ID: <108627.c756045947@nixpkgs.nixlore.dev>
In-Reply-To: <108627@nixpkgs.nixlore.dev>
References: <108627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108627#issuecomment-756045947
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg won't try to build all of staging: it constrains itself to building packages mentioned in commit titles (or those it's specifically requested to build), which is one reason why it's very important to follow CONTRIBUTING.md w.r.t. commit titling.

It does, however, provide a number to indicate how many packages *will* be affected - just targeting master doesn't help here, since Hydra will still have to rebuild all those packages. staging is just a (somewhat hacky) mechanism for batching these so that the aggregate load on Hydra is lower.
