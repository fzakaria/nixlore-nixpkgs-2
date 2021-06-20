From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timedoctor: init at 3.12.12
Date: Sun, 20 Jun 2021 19:40:35 +0000
Message-ID: <127590.rc654979635@nixpkgs.nixlore.dev>
In-Reply-To: <127590.patch.7310407d493e@nixpkgs.nixlore.dev>
References: <127590@nixpkgs.nixlore.dev> <127590.patch.7310407d493e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127590#discussion_r654979635
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/timedoctor/default.nix b/pkgs/applications/office/timedoctor/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +
> +# You can debug this package with: $ ELECTRON_ENABLE_LOGGING=true timedoctor
> +let
> +  version = "3.12.12";
> +  sha256 = "01j149c6lacgysll3sajxlb43m1al08kdcwc6zyzw80nrp4iagf6";
> +in
> +appimageTools.wrapType2 {
> +  multiPkgs = _: with _; [

```suggestion
  name = "timedoctor-${version}";
  src = fetchurl {
    inherit sha256;
    url = "https://repo2.timedoctor.com/td-desktop-hybrid/prod/v${version}/timedoctor-desktop_${version}_linux-x86_64.AppImage";
  };

  multiPkgs = _: with _; [
```
