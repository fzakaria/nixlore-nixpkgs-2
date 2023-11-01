From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kssd: 1.1 -> 2.21; enable aarch64-linux support
Date: Wed, 01 Nov 2023 09:57:22 +0000
Message-ID: <243431.rc1378598383@nixpkgs.nixlore.dev>
In-Reply-To: <243431.patch.10c3a4062187@nixpkgs.nixlore.dev>
References: <243431@nixpkgs.nixlore.dev> <243431.patch.10c3a4062187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243431#discussion_r1378598383
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/kssd/default.nix b/pkgs/applications/science/biology/kssd/default.nix
> @@ -1,38 +1,46 @@
> [...]
> +
> +    install -vD kssd $out/bin/kssd
> +
> +    runHook postInstall
>    '';
>  
> +  passthru.tests = {
> +    simple = runCommand "${finalAttrs.pname}-test" { } ''

ok, i can reproduce segfault locally

```
/build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 2:     6 Aborted                 (core dumped) /nix/store/a56iln8xbjz38ixfjz2w804y0mpix4kd-kssd-2.21/bin/kssd dist -L /nix/store/97nwzkrxz4ir9rp6b1nrar5mrnp3l0ha-source/shuf_file/L3K10.shuf -r /nix/store/97nwzkrxz4ir9rp6b1nrar5mrnp3l0ha-source/test_fna/seqs1 -o $out/reference
error: builder for '/nix/store/ywfwn7ix85h6xq6v44x83i25mm312x9r-kssd-test.drv' failed with exit code 134;
       last 2 log lines:
       > *** buffer overflow detected ***: terminated
       > /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 2:     6 Aborted                 (core dumped) /nix/store/a56iln8xbjz38ixfjz2w804y0mpix4kd-kssd-2.21/bin/kssd dist -L /nix/store/97nwzkrxz4ir9rp6b1nrar5mrnp3l0ha-source/shuf_file/L3K10.shuf -r /nix/store/97nwzkrxz4ir9rp6b1nrar5mrnp3l0ha-source/test_fna/seqs1 -o $out/reference
       For full logs, run 'nix log /nix/store/ywfwn7ix85h6xq6v44x83i25mm312x9r-kssd-test.drv'.

```
