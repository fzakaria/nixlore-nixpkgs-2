From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.nscd: init, remove nixosTests.resolv
Date: Fri, 14 Oct 2022 08:37:27 +0000
Message-ID: <194916.c1278678756@nixpkgs.nixlore.dev>
In-Reply-To: <194916@nixpkgs.nixlore.dev>
References: <194916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194916#issuecomment-1278678756
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the `_gateway` hostname resolution seems to fail on aarch64.

Could it be related to `STRCASE_IN_SET` https://github.com/systemd/systemd/blob/0da2bb7414a53957287aacc5811fc7c52c13b730/src/basic/hostname-util.h#L55 ?

[Edit]: it the getent call does not fail on a aarch64 host but does fail in a aarch64 VM running on that very same host. :thinking:
