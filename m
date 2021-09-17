From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: Add an environment variable for specifying an NSS search path
Date: Fri, 17 Sep 2021 02:02:23 +0000
Message-ID: <111194.c921396106@nixpkgs.nixlore.dev>
In-Reply-To: <111194@nixpkgs.nixlore.dev>
References: <111194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111194#issuecomment-921396106
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the patch doesn't apply anymore after glibc moved some stuff around: https://github.com/bminor/glibc/commit/f8847d83e17774ed5e9c0f75ef693680b91bcae4.

Moving the fallback module loading logic after this line seems to work:
https://github.com/bminor/glibc/blob/f8847d83e17774ed5e9c0f75ef693680b91bcae4/nss/nss_module.c#L135
