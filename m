From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: p11-kit fails to build locally on non-NixOS systems (single-user install) due to failing tests on master
Date: Mon, 31 Aug 2020 02:25:02 +0000
Message-ID: <96715.c683517087@nixpkgs.nixlore.dev>
In-Reply-To: <96715@nixpkgs.nixlore.dev>
References: <96715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96715#issuecomment-683517087
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on looking at the [`p11_test_copy_setgid` code](https://github.com/p11-glue/p11-kit/blob/0.23.20/common/test.c#L581), perhaps this happens when you have `/tmp` on a filesystem mounted `nosuid`?
