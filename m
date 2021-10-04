From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpfmon: init at 2.50
Date: Mon, 04 Oct 2021 14:39:14 +0000
Message-ID: <140488.rc721431443@nixpkgs.nixlore.dev>
In-Reply-To: <140488.patch.04f959640594@nixpkgs.nixlore.dev>
References: <140488@nixpkgs.nixlore.dev> <140488.patch.04f959640594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140488#discussion_r721431443
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bpfmon/default.nix b/pkgs/os-specific/linux/bpfmon/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  buildInputs = [ libpcap yascreen ];
> +  makeFlags = [ "DESTDIR=$(out)" ];
> +
> +  meta = with lib; {
> +    description = "BPF based visual packet rate monitor";
> +    homepage = "https://github.com/bbonev/bpfmon";
> +    maintainers = [ maintainers.arezvov ];
> +    license = licenses.gpl2Only;

https://github.com/bbonev/bpfmon/blob/v2.50/bpfmon.c#L4
https://github.com/bbonev/bpfmon/blob/v2.50/Makefile#L3
```suggestion
    license = licenses.gpl2Plus;
```
