From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Sun, 12 Jun 2022 19:54:30 +0000
Message-ID: <175919.c1153277390@nixpkgs.nixlore.dev>
In-Reply-To: <175919@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#issuecomment-1153277390
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Looks like you are using FIDO for authentication? Or do you just have it enabled on your hosts? Running `healthchecks-manage check` works in the test runner, as well as on one of my hosts.

I don't use FIDO yet and so I am unsure how to reproduce your issue locally. Does it work if you add `python3Packages.fido2` to `propagatedBuildInputs` of `healthchecks`? If so, i can test for the fido security option of course.

It's a much more open problem in general as healthchecks supports quite a few integrations which of course may introduce additional runtime-dependencies. Personally I believe supporting the core functionality out of the box and using overrides for integrations with runtime dependencies is at least a first good step. Or do we need options for all of them?
