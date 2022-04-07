From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.pycurl: disable failing tests, add SuperSandro2000 as maintainer
Date: Thu, 07 Apr 2022 12:58:04 +0000
Message-ID: <166335.c1091704303@nixpkgs.nixlore.dev>
In-Reply-To: <166335@nixpkgs.nixlore.dev>
References: <166335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166335#issuecomment-1091704303
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you use http://localhost:631 in the meantime?

No, because the system fails to even build without this PR's patch. Just enabling cups (to use it at all) pulls in `system-config-printer`, which depends on `pycurl` as `builtInput`, which then fails to build and prevents the whole system's derivation from building. Workaround is to disable `services.printing`, or to pull in this patch manually.
