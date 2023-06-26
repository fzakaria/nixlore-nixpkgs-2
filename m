From: "frogamic" <frogamic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitrokey-app2: init at 2.0.1
Date: Mon, 26 Jun 2023 13:52:17 +0000
Message-ID: <239052.rc1242231151@nixpkgs.nixlore.dev>
In-Reply-To: <239052.patch.1dad437933c2@nixpkgs.nixlore.dev>
References: <239052@nixpkgs.nixlore.dev> <239052.patch.1dad437933c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239052#discussion_r1242231151
X-GitHub-Login: frogamic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nitrokey-app2/default.nix b/pkgs/tools/security/nitrokey-app2/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description      = "Graphical application to manage Nitrokey devices";
> +    homepage         = "https://github.com/Nitrokey/nitrokey-app2";
> +    license          = licenses.asl20;
> +    maintainers      = with maintainers; [ panicgh frogamic ];
> +  };

```suggestion
  meta = with lib; {
    description      = "Graphical application to manage Nitrokey devices";
    homepage         = "https://github.com/Nitrokey/nitrokey-app2";
    license          = licenses.asl20;
    maintainers      = with maintainers; [ panicgh frogamic ];
    mainProgram      = "nitrokeyapp";
  };
```

To allow `nix run nitrokey-app2`
