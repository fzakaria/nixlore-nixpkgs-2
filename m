From: "jordanisaacs" <jordanisaacs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lssecret: init at `722013dc`
Date: Thu, 06 Apr 2023 19:09:56 +0000
Message-ID: <202089.rc1160160756@nixpkgs.nixlore.dev>
In-Reply-To: <202089.patch.9af54d06f85f@nixpkgs.nixlore.dev>
References: <202089@nixpkgs.nixlore.dev> <202089.patch.9af54d06f85f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202089#discussion_r1160160756
X-GitHub-Login: jordanisaacs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lssecret/default.nix b/pkgs/misc/lssecret/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  installPhase = "install -Dsm555 lssecret $out/bin/lssecret";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ libsecret ];
> +
> +  meta = {
> +    description = "A tool to list passwords and other secrets stored using the org.freedesktop.secrets dbus api";
> +    license = lib.licenses.unlicense;

Needs platforms, maintainer, and homepage. See: https://nixos.org/manual/nixpkgs/stable/#var-meta-maintainers and https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-new-packages. If you cannot be a maintainer feel free to add me:
```
maintainers = with lib.maintainers; [jordanisaacs]
```
