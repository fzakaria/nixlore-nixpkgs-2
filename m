From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-cloud: init at 0.129.0
Date: Tue, 05 Sep 2023 07:38:02 +0000
Message-ID: <239378.rc1315495908@nixpkgs.nixlore.dev>
In-Reply-To: <239378.rc1315216207@nixpkgs.nixlore.dev>
References: <239378@nixpkgs.nixlore.dev> <239378.rc1315216207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239378#discussion_r1315495908
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/yandexcloud-cli/default.nix b/pkgs/tools/admin/yandexcloud-cli/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +      --add-flags container \
> +      --add-flags docker-credential
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru = {
> +    inherit sources;

So that `update-source-version` can locate the expression to update hashes for each platform.
See [`rg -- --source-key=\"sources`](https://sourcegraph.com/search?q=repo:%5Egithub%5C.com/NixOS/nixpkgs%24+--source-key%3D%22sources) for other (but likely not all) examples of this pattern.
