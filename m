From: "ztmr" <ztmr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] yottadb: init at r2.02, nixos/yottadb: init
Date: Sun, 10 Apr 2022 16:53:17 +0000
Message-ID: <167220.rc846809133@nixpkgs.nixlore.dev>
In-Reply-To: <167220.rc846040659@nixpkgs.nixlore.dev>
References: <167220@nixpkgs.nixlore.dev> <167220.rc846040659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167220#discussion_r846809133
X-GitHub-Login: ztmr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/yottadb/default.nix b/pkgs/development/yottadb/default.nix
> @@ -0,0 +1,168 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A proven Multi-Language NoSQL database engine";
> +    homepage = "https://gitlab.com/YottaDB/DB/YDB";
> +    license = licenses.agpl3;
> +    maintainers = [ maintainers.ztmr ];
> +    platforms = [ "aarch64-linux" "armv7l-linux" "armv6l-linux" "x86_64-linux" ];

I am not so sure about this. YottaDB is a specific piece of software -- it has some parts written in assembler for its target platform and was once supported on various platforms like VAX, Alpha, SPARC, HP9000, and x86, x86_64 were added later, and ARM-flavours were added only recently. There is also RISC-V merge request that might be merged eventually...
So I think it makes sense to list these supported platforms explicitly...
