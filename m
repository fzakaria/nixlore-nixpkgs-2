From: "MrMebelMan" <MrMebelMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ORY Kratos: init at v0.6.0-alpha.1
Date: Wed, 05 May 2021 07:42:36 +0000
Message-ID: <121706.c832482894@nixpkgs.nixlore.dev>
In-Reply-To: <121706@nixpkgs.nixlore.dev>
References: <121706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121706#issuecomment-832482894
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmilata, thanks for the great suggestions!
Btw, I've managed to run tests by overriding the `postBuild` hook with `make test`, but there was so many weird errors like:

```dial unix /var/run/docker.sock: connect: no such file or directory```

```Get "https://www.ory.sh/kratos/docs/fallback/settings?flow=4015243c-fe9c-4d81-a30f-1b65be26cf2f": dial tcp: lookup www.ory.sh on [::1]:53: read udp [::1]:52172->[::1]:53: read: connection refused```

```I[#/version] S[#/properties/version/pattern] does not match pattern "^v(0|[1-9]\\d*)\\.(0|[1-9]\\d*)\\.(0|[1-9]\\d*)(?:-((?:0|[1-9]\\d*|\\d*[a-zA-Z-][0-9a-zA-Z-]*)(?:\\.(?:0|[1-9]\\d*|\\d*[a-zA-Z-][0-9a-zA-Z-]*))*))?(?:\\+([0-9a-zA-Z-]+(?:\\.[0-9a-zA-Z-]+)*))?$"```

I honestly have no idea how to fix these docker & lookup errors, but the binary seems to be working fine... Would it be ok if I skip the check phase? Some of the errors can be fixed by adding sqlite dependency to checkInputs, but it's not enough :/
