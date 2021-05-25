From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdk4: init at unstable-2021-04-27
Date: Tue, 25 May 2021 22:01:48 +0000
Message-ID: <124354.rc639237399@nixpkgs.nixlore.dev>
In-Reply-To: <124354.r668411290@nixpkgs.nixlore.dev>
References: <124354@nixpkgs.nixlore.dev> <124354.r668411290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124354#discussion_r639237399
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mdk3/default.nix b/pkgs/tools/networking/mdk3/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  installFlags = [ "PREFIX=$(out)" "SBINDIR=$(PREFIX)/bin" ];
> +
> +  meta = with lib; {
> +    description = "A tool that injects data into wireless networks";
> +    homepage = "https://github.com/aircrack-ng/mdk3";
> +    maintainers = with maintainers; [ fortuneteller2k ];
> +    license = licenses.gpl3Only;

Looks like [GPLv2+](https://github.com/aircrack-ng/mdk3/blob/master/src/osdep/dummy.c#L6-L9).

```suggestion
    license = licenses.gpl2Plus;
```
