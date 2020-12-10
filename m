From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: init at 1.6.0-git
Date: Thu, 10 Dec 2020 20:44:58 +0000
Message-ID: <106576.c742787768@nixpkgs.nixlore.dev>
In-Reply-To: <106576@nixpkgs.nixlore.dev>
References: <106576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106576#issuecomment-742787768
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch shouldn't be upstreamed. I've talked to the developer about this
and not using the default magic database was intended to make it easier to
package on Windows.

On Thu, Dec 10, 2020, 3:42 PM Guillaume Girol <notifications@github.com>
wrote:

> *@symphorien* commented on this pull request.
> ------------------------------
>
> In pkgs/applications/editors/imhex/default.nix
> <https://github.com/NixOS/nixpkgs/pull/106576#discussion_r540482460>:
>
> > +  version = "1.6.0-git"; # adds install target
> +
> +  src = fetchFromGitHub {
> +    owner = "WerWolv";
> +    repo = "ImHex";
> +    #rev = "v${version}";
> +    rev = "e3b5a55eba51aaab1473abf4c2a40975ddd1e9fa";
> +    sha256 = "1nfq2yy21chldkg79r9nnb8n7g9fma6c9fnfy7yqgsl6y7iffxqw";
> +  };
> +
> +  hardeningDisable = [ "format" ];
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];
> +  buildInputs = [ nlohmann_json capstone file glfw3 glm jsoncpp llvm_9 openssl python38 ];
> +
> +  patches = [ ./default-db.patch ];
>
> please submit the patch upstream, and fetch the corresponding commit (in
> your fork) with fetchpatch.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/106576#pullrequestreview-549584810>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AB7X32LQADQKNOCZWF43VWDSUEXCPANCNFSM4UVKOVVA>
> .
>
