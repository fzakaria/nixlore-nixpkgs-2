From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: init at 1.6.0
Date: Mon, 11 Apr 2022 14:47:20 +0000
Message-ID: <167221.r938129209@nixpkgs.nixlore.dev>
In-Reply-To: <167221@nixpkgs.nixlore.dev>
References: <167221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167221#pullrequestreview-938129209
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

paperless-ngx is backwards-compatible with paperless-ng and, so far, only contains minor improvements and bugfixes.
There's no reason to keep `paperless-ng`, which won't be developed any further.

[Here's](https://github.com/erikarvstedt/nixpkgs/commits/paperless-ngx-ea) an enhanced version of this branch.
@lukegb, you can fetch this via `git fetch https://github.com/erikarvstedt/nixpkgs paperless-ngx-ea:paperless-ngx-ea`.
Contents:
- Remove pkg `paperless-ng` and add alias to `paperless-ngx`
- Rename `services.paperless-ng` to `services.paperless` and use package `paperless-ngx`.
  This is fully backwards compatible and works seamlessly for existing users of `paperless-ng`.

We can also move these changes to a separate PR. In this case, commit `nixos/tests: add test for paperless-ngx using paperless-ng module` should be removed from this PR.

cc @mweinelt
