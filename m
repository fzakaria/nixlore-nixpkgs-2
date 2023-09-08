From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jq: 1.6 -> 1.7
Date: Fri, 08 Sep 2023 20:18:30 +0000
Message-ID: <246515.c1712178077@nixpkgs.nixlore.dev>
In-Reply-To: <246515@nixpkgs.nixlore.dev>
References: <246515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246515#issuecomment-1712178077
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the confusion - the jq–build is indeed working, but `pkgs.yq` [depends on jq](https://github.com/NixOS/nixpkgs/blob/c49f338aeb7dee8ac3c7d1be3dbf0a6be996fd31/pkgs/development/python-modules/yq/default.nix#L26) and with this PR `yq` fails the tests.

AFAICT the issue is indeed because of a change of behaviour of jq [of something in the `yq` test](https://github.com/kislyuk/yq/blob/develop/test/test.py#L139C45-L139C72) and I raised an issue there https://github.com/kislyuk/yq/issues/172
