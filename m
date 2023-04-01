From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafana-loki,promtail: 2.7.4 -> 2.8.0, remove buildGoModule pin, add myself as maintainer
Date: Sat, 01 Apr 2023 21:58:20 +0000
Message-ID: <223757.rc1155184126@nixpkgs.nixlore.dev>
In-Reply-To: <223757.rc1154957960@nixpkgs.nixlore.dev>
References: <223757@nixpkgs.nixlore.dev> <223757.rc1154957960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223757#discussion_r1155184126
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/loki/default.nix b/pkgs/servers/monitoring/loki/default.nix
> @@ -54,7 +54,7 @@ buildGoModule rec {
>      description = "Like Prometheus, but for logs";
>      license = with licenses; [ agpl3Only asl20 ];
>      homepage = "https://grafana.com/oss/loki/";
> -    maintainers = with maintainers; [ willibutz globin mmahut ];
> +    maintainers = with maintainers; [ willibutz globin mmahut indeednotjames ];
>      platforms = platforms.unix;

Took a decent while to compile from scratch:
```bash
❯ nix-build -A pkgsCross.x86_64-freebsd.grafana-loki
/nix/store/3l3irkk9aw6h9dgx6qn5nmik4bym5g6v-grafana-loki-x86_64-unknown-freebsd13-2.7.4
❯ file result/bin/*
result/bin/logcli:      ELF 64-bit LSB executable, x86-64, version 1 (FreeBSD), dynamically linked, interpreter /libexec/ld-elf.so.1, Go BuildID=6lZq-V9UeCRKTYdXek8f/NYD_WYwJaCF580YhsjNI/9jb1AW3bhPtPnNLcWZuF/PXcUiWiKviscMaEru4wZ, stripped
result/bin/loki:        ELF 64-bit LSB executable, x86-64, version 1 (FreeBSD), dynamically linked, interpreter /libexec/ld-elf.so.1, Go BuildID=tRS_s9fFV4EnYqCD83qt/ZXynWpT4OP_AN_Z5LsWK/Wsy56FglfdPorzZlKkBb/vEJ8cl8xa-LW40dAYBOK, stripped
result/bin/loki-canary: ELF 64-bit LSB executable, x86-64, version 1 (FreeBSD), dynamically linked, interpreter /libexec/ld-elf.so.1, Go BuildID=Bc4Woh_7Wyc4TM3sFUqW/QAat7p3fnb58-WEv_5i6/xq-ITXlM1oRq4KIh1H_6/NeMsLmDRD8THPpAq1USx, stripped
result/bin/promtail:    ELF 64-bit LSB executable, x86-64, version 1 (FreeBSD), dynamically linked, interpreter /libexec/ld-elf.so.1, Go BuildID=v8sMpP1An8VjLW799gya/uM8d1x6OZOSnXdSD30Eb/ApOIDl0t5Ux9gsggToa6/X14UW_THl-9d642WG0g3, stripped
```

Upstream officially supports freebsd as target, and I see no reason why nixpkgs should drop it.

Is anyone actually using nixpkgs to compile loki for freebsd?
Lol no, extremely unlikely.

Should we actively prevent it?
No, I don't think so.
