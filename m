From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anuko-time-tracker: init at 1.22.19.5806
Date: Thu, 02 Feb 2023 13:04:54 +0000
Message-ID: <214063.rc1094506069@nixpkgs.nixlore.dev>
In-Reply-To: <214063.r1281019069@nixpkgs.nixlore.dev>
References: <214063@nixpkgs.nixlore.dev> <214063.r1281019069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214063#discussion_r1094506069
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/anuko/default.nix b/pkgs/servers/web-apps/anuko/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    cp -R * $out/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Simple, easy to use, open source time tracking system";
> +    homepage = "https://github.com/anuko/timetracker/";
> +    license = licenses.sspl;
> +    maintainers = with maintainers; [ michaelshmitty ];

The with pattern is discouraged, you should try to avoid it and do something like the suggestion bellow, you can read more about it here https://github.com/NixOS/nixpkgs/pull/209325
``` suggestion
meta = {
    description = "Simple, easy to use, open source time tracking system";
    homepage = "https://github.com/anuko/timetracker/";
    license = lib.licenses.sspl;
    maintainers = with lib.maintainers; [ michaelshmitty ];
```
