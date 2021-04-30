From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dyndnsc: 0.5.1 -> 0.6.1
Date: Fri, 30 Apr 2021 13:22:03 +0000
Message-ID: <120447.c830090936@nixpkgs.nixlore.dev>
In-Reply-To: <120447@nixpkgs.nixlore.dev>
References: <120447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120447#issuecomment-830090936
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @AluisioASG I think connexion broke in the last week or so. Can you fix it so that we can check if dyndnsc still builds?

@SuperSandro2000 it's incompatible with the currently packaged version of `openapi-spec-validator` (https://github.com/zalando/connexion/issues/1343). To fix it for the entirety of Nixpkgs we'd probably have to package a `openapi-spec-validator_0_29` just for it.

However, in `dyndnsc`'s case we can just disable the tests that use it in `json-logging`. We already do that with FastAPI, which is similarly broken (https://github.com/NixOS/nixpkgs/pull/112701#issuecomment-790057965) and I only don't suggest doing the same with Sanic because #120881 is well underway.
