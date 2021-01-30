From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Sat, 30 Jan 2021 15:47:00 +0000
Message-ID: <109393.rc567263048@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc563157775@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc563157775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r567263048
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee-clef.nix b/nixos/modules/services/networking/bee-clef.nix
> @@ -0,0 +1,76 @@
> [...]
> +      wantedBy = [ "bee.service" ];
> +      serviceConfig = {
> +        ExecStart = [
> +          "${pkgs.bee-clef}/clef-service start"
> +        ];
> +        ExecStop = [
> +          "${pkgs.bee-clef}/clef-service stop"
> +        ];

@attila-lendvai if there is only a single command to run in an `ExecStart` or `ExecStop` you can specify a string **or** a list of strings, like so:
```
ExecStart = "${pkgs.bee-clef}/clef-service start";
```

So what you had is fine, or what I have shown above is fine. Typically it makes more sense to use a single string approach if you aren't passing a list. But like I said... no longer relevant.
