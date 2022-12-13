From: "wanderer" <wanderer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] etesync-dav: fix dependencies
Date: Tue, 13 Dec 2022 19:06:56 +0000
Message-ID: <205675.rc1047619160@nixpkgs.nixlore.dev>
In-Reply-To: <205675.patch.b8a839e5f60f@nixpkgs.nixlore.dev>
References: <205675@nixpkgs.nixlore.dev> <205675.patch.b8a839e5f60f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205675#discussion_r1047619160
X-GitHub-Login: wanderer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/etesync-dav/default.nix b/pkgs/applications/misc/etesync-dav/default.nix
> @@ -1,38 +1,23 @@
> [...]
>        flask-wtf = super.flask-wtf.overridePythonAttrs (old: rec {
>          version = "0.15.1";
>          src = old.src.override {
>            inherit version;
>            sha256 = "ff177185f891302dc253437fe63081e7a46a4e99aca61dfe086fb23e54fff2dc";
>          };
> +        doCheck = false;
>          disabledTests = [

since doCheck is false, you can remove `disabledTests`
