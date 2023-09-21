From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3,opencv4: disable some unnecessary vendoring on Darwin
Date: Thu, 21 Sep 2023 13:51:31 +0000
Message-ID: <256444.c1729629407@nixpkgs.nixlore.dev>
In-Reply-To: <256444@nixpkgs.nixlore.dev>
References: <256444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256444#issuecomment-1729629407
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maintainers, I think I'm going to need your help here:

- opencv4 tests seem to randomly fail on x86_64-linux? It [passed](https://logs.ofborg.org/?key=nixos/nixpkgs.256444&attempt_id=dcd64869-2c54-49fd-9f59-a2e22e9ea94d) in one ofborg invocation, [didn't pass](https://logs.ofborg.org/?key=nixos/nixpkgs.256444&attempt_id=f2b58913-14e1-457f-b884-5e0ba483e853) in the other, even though there isn't even a diff caused by this PR on x86_64-linux.
- `opencv4-tests` fails on Darwin with this PR even though `opencv4` itself builds fine, and I don't have access to a Darwin host to debug this further.

In case this wasn't clear in the PR description, this is CVE-2023-4863 remediation related.
