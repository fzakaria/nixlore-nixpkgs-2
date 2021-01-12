From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetube: init at 0.12.0
Date: Tue, 12 Jan 2021 12:43:31 +0000
Message-ID: <109036.rc555742619@nixpkgs.nixlore.dev>
In-Reply-To: <109036.patch.46b7ee4769e8@nixpkgs.nixlore.dev>
References: <109036@nixpkgs.nixlore.dev> <109036.patch.46b7ee4769e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109036#discussion_r555742619
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/freetube/default.nix b/pkgs/applications/video/freetube/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  '';
> +
> +  postFixup = ''
> +    makeWrapper ${electron}/bin/electron $out/bin/${pname} \
> +      --add-flags $out/share/${pname}/resources/app.asar
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
See #108938
