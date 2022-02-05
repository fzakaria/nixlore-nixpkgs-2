From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 6.0.1 -> 7.0.0
Date: Sat, 05 Feb 2022 13:30:55 +0000
Message-ID: <158157.c1030626095@nixpkgs.nixlore.dev>
In-Reply-To: <158157@nixpkgs.nixlore.dev>
References: <158157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158157#issuecomment-1030626095
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl What should we do about the failing packages?

There are two categories among them:

1. Packages that fail because `apache-beam` has a `<7.0.0` upper bound on `pyarrow`
2. Packages that fail because `tokenizers` has some broken tests unrelated to `pyarrow`

I patched out the apache-beam constraint, and all of the tests still pass so we might consider doing that for beam to allow it and its dependents to pass.

For tokenizers, we might consider marking that package as broken.

Thoughts?
