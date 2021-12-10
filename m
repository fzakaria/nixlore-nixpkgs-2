From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix GHC loadArchive clang++ error on macOS
Date: Fri, 10 Dec 2021 18:19:30 +0000
Message-ID: <149942.c991192407@nixpkgs.nixlore.dev>
In-Reply-To: <149942@nixpkgs.nixlore.dev>
References: <149942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149942#issuecomment-991192407
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bgamari made the following observation when we discussed this in another channel:

> Oof, that `c++` issue is rather frustrating since it's arguably a workaround for a linker bug which may break currently-working programs
>
> If I understand correctly this patch will break users who specify, e.g.,` extra-libraries: z` in their cabal file
>
> I think a more correct way to work around this bug would be to incorporate a check to ensure that we aren't trying to link against an executable
