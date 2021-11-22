From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otel-cli: init at 0.0.19
Date: Mon, 22 Nov 2021 15:44:08 +0000
Message-ID: <143475.rc754402198@nixpkgs.nixlore.dev>
In-Reply-To: <143475.patch.2c888d48f83b@nixpkgs.nixlore.dev>
References: <143475@nixpkgs.nixlore.dev> <143475.patch.2c888d48f83b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143475#discussion_r754402198
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/otel-cli/default.nix b/pkgs/tools/misc/otel-cli/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  preCheck = ''
> +    # This is necessary due to path hard-coding in the E2E Acceptance Test
> +    ln -s ${getent}/bin/getent /bin/getent
> +    # Must build full binary cli app for test run
> +    go build .
> +  '';
> +  doCheck = false;
> +  meta = with lib; {

```suggestion
  '';

  doCheck = false;

  meta = with lib; {
```
Why are tests disabled?
