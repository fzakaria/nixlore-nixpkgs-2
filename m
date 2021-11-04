From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwin: bypass environment variables from ld.so
Date: Thu, 04 Nov 2021 09:02:25 +0000
Message-ID: <143842.c960569161@nixpkgs.nixlore.dev>
In-Reply-To: <143842@nixpkgs.nixlore.dev>
References: <143842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143842#issuecomment-960569161
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel

>  `kded` _does the same thing_.

Could you elaborate? I'm not familiar with their code and doesn't find related code. I think it's better to just comment there.

> a list of "safe" environment variables 

No. I already explained it in that MR. It's passed to the session program (normal unprivileged, the first positional argument of kwin) executed by kwin, not kwin itself. Passing **anything** is safe here, since user can always simply wrap the session program and add any environment themselves.
