From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alarm-clock-applet: init at 0.4.1
Date: Tue, 09 May 2023 20:55:46 +0000
Message-ID: <230929.rc1189123097@nixpkgs.nixlore.dev>
In-Reply-To: <230929.patch.8ae16df22b63@nixpkgs.nixlore.dev>
References: <230929@nixpkgs.nixlore.dev> <230929.patch.8ae16df22b63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230929#discussion_r1189123097
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/alarm-clock-applet/default.nix b/pkgs/tools/misc/alarm-clock-applet/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "A fully-featured alarm clock with an indicator";
> +    homepage = "https://alarm-clock-applet.github.io";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ aleksana ];
> +    platforms = platforms.unix;

```suggestion
    platforms = platforms.linux;
```

`libayatana-appindicator` is marked as Linux-only in nixpkgs. It should be available on BSDs, but not on Darwin, anyway.
