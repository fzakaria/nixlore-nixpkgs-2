From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdns resolution only works on the second try
Date: Wed, 17 Nov 2021 21:27:53 +0000
Message-ID: <146406.c972060038@nixpkgs.nixlore.dev>
In-Reply-To: <146406@nixpkgs.nixlore.dev>
References: <146406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146406#issuecomment-972060038
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

omg, here is another completely crazy fact:

If, when calling `getaddrinfo`, I hint `ai_family = AF_INET` instead of `AF_UNSPEC`, everything starts to work. Why? Because there is a special case in glibc for when `ai_family = AF_INET` and `AI_CANONNAME` unset – instead of sending `GETAI` to nscd, it sends `GETHOSTBYNAME`, which succeeds, even without a PTR record.
