From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mullvad: init at 2022.1
Date: Thu, 24 Mar 2022 04:11:01 +0000
Message-ID: <157207.rc833899658@nixpkgs.nixlore.dev>
In-Reply-To: <157207.rc832883880@nixpkgs.nixlore.dev>
References: <157207@nixpkgs.nixlore.dev> <157207.rc832883880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157207#discussion_r833899658
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mullvad/libwg.nix b/pkgs/applications/networking/mullvad/libwg.nix
> @@ -0,0 +1,35 @@
> [...]
> +  vendorSha256 = "qvymWCdJ+GY90W/Fpdp+r1+mTq6O4LyN2Yw/PjKdFm0=";
> +
> +  # XXX: hack to make the ar archive go to the correct place
> +  # This is necessary because passing `-o ...` to `ldflags` does not work
> +  # (this doesn't get communicated everywhere in the chain, apparently, so
> +  # `go` complains that it can't find an `a.out` file).
> +  GOBIN = "${placeholder "out"}/lib";
> +  ldflags = [ "-buildmode=c-archive" ];

https://stackoverflow.com/questions/22267189/what-does-the-w-flag-mean-when-passed-in-via-the-ldflags-option-to-the-go-comman

> You will get the smallest binaries if you compile with -ldflags '-w -s'.
>
> The -w turns off DWARF debugging information: you will not be able to use gdb on the binary to look at specific functions or set breakpoints or get stack traces, because all the metadata gdb needs will not be included. You will also not be able to use other tools that depend on the information, like pprof profiling.
>
> The -s turns off generation of the Go symbol table: you will not be able to use go tool nm to list the symbols in the binary. strip -s is like passing -s to -ldflags but it doesn't strip quite as much. go tool nm might still work after strip -s. I am not completely sure.
>
> None of these — not -ldflags -w, not -ldflags -s, not strip -s — should affect the execution of the actual program. They only affect whether you can debug or analyze the program with other tools.

https://pkg.go.dev/cmd/link


lets add the explanation of them to
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/go.section.md#ldflags-var-go-ldflags
