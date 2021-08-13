From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libint: cmake build and SSE
Date: Fri, 13 Aug 2021 09:56:15 +0000
Message-ID: <133258.c898340252@nixpkgs.nixlore.dev>
In-Reply-To: <133258@nixpkgs.nixlore.dev>
References: <133258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133258#issuecomment-898340252
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the Fortran issue: it is the `LIBINT2_REALTYPE`. For some reason the Fortran interface and the vectorised instructions are incompatible. Either Fortran or vectorisation ... I will try to see if I can get the C part to build with vectorisation and the Fortran part without. Otherwise I will make this conditional. Not using vectorisation at all is probably a deal worse than introducing a conditional for Fortran.
