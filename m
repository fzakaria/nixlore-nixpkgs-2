From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nitrokey-app2: init at 2.1.2
Date: Wed, 13 Sep 2023 16:15:02 +0000
Message-ID: <243049.rc1324761825@nixpkgs.nixlore.dev>
In-Reply-To: <243049.patch.246013fb2537@nixpkgs.nixlore.dev>
References: <243049@nixpkgs.nixlore.dev> <243049.patch.246013fb2537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243049#discussion_r1324761825
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nitrokey-app2/default.nix b/pkgs/tools/security/nitrokey-app2/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +      --set-default CRYPTOGRAPHY_OPENSSL_NO_LEGACY 1
> +  '';
> +
> +  meta = with lib; {
> +    description = "This application allows to manage Nitrokey 3 devices";
> +    homepage = "https://github.com/Nitrokey/nitrokey-app2";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ _999eagle ];

Set the main program so you can i.e. `nix run` it
```suggestion
    maintainers = with maintainers; [ _999eagle ];
    mainProgram = "nitrokeyapp";
```

(I'm not sure why the suggestion tool wants to delete and re-add the same line but :+1:)
