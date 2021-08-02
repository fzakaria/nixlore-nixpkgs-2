From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-cli: init 20200106
Date: Mon, 02 Aug 2021 00:08:21 +0000
Message-ID: <131275.rc680587241@nixpkgs.nixlore.dev>
In-Reply-To: <131275.patch.88cb7c8f6329@nixpkgs.nixlore.dev>
References: <131275@nixpkgs.nixlore.dev> <131275.patch.88cb7c8f6329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131275#discussion_r680587241
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-cli/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-cli/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    mkdir -p $out/share/
> +    cp ./bin/telegram-cli $out/bin/telegram-wo-key
> +    cp ./tg-server.pub $out/share/
> +    cat > $out/bin/telegram-cli <<EOF
> +    #!${runtimeShell}
> +    $out/bin/telegram-wo-key -k $out/share/tg-server.pub "\$@"
> +    EOF
> +    chmod +x $out/bin/telegram-cli

```suggestion
    makeWrapper $out/bin/telegram-wo-key $out/bin/telegram-cli \
      --add-flags "-k $out/share/tg-server.pub"
```
