From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hblock: init at 3.4.1
Date: Mon, 08 May 2023 17:15:15 +0000
Message-ID: <230704.rc1187687113@nixpkgs.nixlore.dev>
In-Reply-To: <230704.patch.6fbca348755d@nixpkgs.nixlore.dev>
References: <230704@nixpkgs.nixlore.dev> <230704.patch.6fbca348755d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230704#discussion_r1187687113
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hblock/default.nix b/pkgs/tools/networking/hblock/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  buildInputs = [ coreutils curl gnugrep gawk ];
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installFlags = [
> +    "DESTDIR=$(out)"
> +    "prefix="
> +    "SKIP_INSTALL_SERVICE=1"

this doesn't do anything since `systemctl` doesn't exist in the environment, if you do want to install the systemd files, you can do this instead
```suggestion
    "SYSTEMCTL=true"
```
