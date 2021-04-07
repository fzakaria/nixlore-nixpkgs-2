From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hey-mail: init at 1.1.0
Date: Wed, 07 Apr 2021 07:57:22 +0000
Message-ID: <117878.rc608425871@nixpkgs.nixlore.dev>
In-Reply-To: <117878.patch.de4ea338c569@nixpkgs.nixlore.dev>
References: <117878@nixpkgs.nixlore.dev> <117878.patch.de4ea338c569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117878#discussion_r608425871
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/hey-mail/default.nix b/pkgs/applications/networking/mailreaders/hey-mail/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +    librarypath="${lib.makeLibraryPath deps}"
> +
> +    wrapProgram $out/hey-mail \
> +      --prefix LD_LIBRARY_PATH : "$librarypath" \
> +      --prefix PATH : $out/bin
> +
> +    install -Dm755 $out/hey-mail $out/bin/hey-mail

```suggestion
    install -Dm755 $out/hey-mail $out/bin/hey-mail
    
    wrapProgram $out/bin/hey-mail \
      --prefix LD_LIBRARY_PATH : "$librarypath"
```

this should be sufficient.
