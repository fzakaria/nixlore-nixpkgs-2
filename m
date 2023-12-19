From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/top-level: improve replaceRuntimeDependencies
Date: Tue, 19 Dec 2023 19:37:17 +0000
Message-ID: <257234.c1863366309@nixpkgs.nixlore.dev>
In-Reply-To: <257234@nixpkgs.nixlore.dev>
References: <257234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257234#issuecomment-1863366309
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Today I just faced with `replaceRuntimeDependencies` requiring IFD.

Note that even this improved version requires IFD. Really, that requirement is very unlikely to go away, because in order to know the references, the build result has to be known. (Technically, you could fetch the entire build input closure as a superset of the references (which would be doable in a very hacky way), but that tends to be extremely large.)
