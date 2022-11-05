From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sane: point env vars to /etc for quick reload
Date: Sat, 05 Nov 2022 16:29:10 +0000
Message-ID: <199667.c1304581284@nixpkgs.nixlore.dev>
In-Reply-To: <199667@nixpkgs.nixlore.dev>
References: <199667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199667#issuecomment-1304581284
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did not test yet but in principle I'm not opposed to this change. A few remarks:
> 
>     * opengl stuff has the same problem and points to /run; is there an advantage for that in comparison to /etc?

I was thinking of using /run at first, but I don't know how to make atomic changes there, so opted for `environment.etc.*` instead.
 
>     * instead of using LD_LIBRARY_PATH I'd rather add /etc/sane-libs to the rpath of ${sane-backends}/lib/libsane.so (a bit like addOpenGLrunPath)

I agree, but that's off-topic for this PR.
 
>     * we should probably hold off from doing that until 22.11 feature freeze changes

Are you talking about the LD_LIBRARY_PATH suggestions above or this PR? (I would like to get this PR in for the upcoming release.)
