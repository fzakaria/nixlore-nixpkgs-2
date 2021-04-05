From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vouch-proxy: init at 0.23.1
Date: Mon, 05 Apr 2021 18:30:22 +0000
Message-ID: <118615.rc607251924@nixpkgs.nixlore.dev>
In-Reply-To: <118615.patch.6a0969542dbb@nixpkgs.nixlore.dev>
References: <118615@nixpkgs.nixlore.dev> <118615.patch.6a0969542dbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118615#discussion_r607251924
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/vouch-proxy/default.nix b/pkgs/servers/vouch-proxy/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  # You must set `VOUCH_JWT_SECRET` or the equivalent YAML config to avoid
> +  # trouble.
> +  postInstall = ''
> +    cp -r static/ templates/ $out
> +    wrapProgram "$out/bin/vouch-proxy" --set VOUCH_ROOT "$out"
> +  '';
> +
> +  meta = with pkgs.lib; {

```suggestion
  meta = with.lib; {
```
