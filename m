From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] merge-request-notifier: init at 1.7.0
Date: Tue, 09 Feb 2021 00:27:24 +0000
Message-ID: <89203.rc572474756@nixpkgs.nixlore.dev>
In-Reply-To: <89203.patch.6dec37295da0@nixpkgs.nixlore.dev>
References: <89203@nixpkgs.nixlore.dev> <89203.patch.6dec37295da0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89203#discussion_r572474756
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/merge-request-notifier/default.nix b/pkgs/applications/version-management/merge-request-notifier/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    patchelf --set-interpreter "${dynamic-linker}" --set-rpath "${rpath}" ${targetPath}/chrome-sandbox
> +    patchelf --set-rpath "${rpath}" ${targetPath}/libGLESv2.so
> +
> +    mkdir -p $out/bin
> +    ln -s ${targetPath}/merge-request-notifier $out/bin/merge-request-notifier
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```

stdenv.lib got recently deprecated.
