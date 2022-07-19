From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ix: resholve so we do not have to wrap
Date: Tue, 19 Jul 2022 17:01:30 +0000
Message-ID: <181900.rc924756003@nixpkgs.nixlore.dev>
In-Reply-To: <181900.patch.0dd53c79dcbf@nixpkgs.nixlore.dev>
References: <181900@nixpkgs.nixlore.dev> <181900.patch.0dd53c79dcbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181900#discussion_r924756003
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ix/default.nix b/pkgs/tools/misc/ix/default.nix
> @@ -1,26 +1,31 @@
> [...]
> +    runHook postInstall
>    '';
>  
> +  solutions.default = {
> +    scripts = [ "bin/ix" ];
> +    interpreter = runtimeShell;
> +    inputs = [ curl ];
> +    keep."$echo" = true;

It looks like this is solving for this line in the target script:

```bash
            d) $echo curl $opts -X DELETE ix.io/$OPTARG; return;;
```

I don't see an `echo` variable defined anywhere in the script, so I wonder if this is a bug/typo in the source? @peterhoeg @asymmetric have either of you used this `-d` flag?
