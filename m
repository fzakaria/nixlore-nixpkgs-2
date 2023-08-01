From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eclipses: 2023-03 -> 2023-06
Date: Tue, 01 Aug 2023 13:36:35 +0000
Message-ID: <246202.rc1280659378@nixpkgs.nixlore.dev>
In-Reply-To: <246202.patch.9f7801869fa8@nixpkgs.nixlore.dev>
References: <246202@nixpkgs.nixlore.dev> <246202.patch.9f7801869fa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246202#discussion_r1280659378
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/update.sh b/pkgs/applications/editors/eclipse/update.sh
> @@ -0,0 +1,78 @@
> [...]
> +    month = "03";
> +elif [[ "$buildmonth" == "05" || "$buildmonth" == "07" ]]; then
> +    month = "06";
> +elif [[ "$buildmonth" == "08" || "$buildmonth" == "10" ]]; then
> +    month = "09";
> +elif [[ "$buildmonth" == "11" || "$buildmonth" == "01" ]]; then
> +    month = "12";
> +fi

I think you should get an error here since bash doesn't expect spaces surrounding `=`.

Btw, I think using `case` may be more idiomatic:

```suggestion
case "$buildmonth" in
    '02'|'04') month='03' ;;
    '05'|'07') month='06' ;;
    '08'|'10') month='09' ;;
    '11'|'01') month='12' ;;
esac
```
