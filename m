From: "haskelious" <haskelious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procmail: 3.22 -> 3.24
Date: Mon, 05 Sep 2022 14:27:14 +0000
Message-ID: <189522.rc962961733@nixpkgs.nixlore.dev>
In-Reply-To: <189522.rc962325630@nixpkgs.nixlore.dev>
References: <189522@nixpkgs.nixlore.dev> <189522.rc962325630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189522#discussion_r962961733
X-GitHub-Login: haskelious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/procmail/default.nix b/pkgs/applications/misc/procmail/default.nix
> @@ -1,22 +1,22 @@
> [...]
> -  version = "3.22";
> +  version = "3.24";
>  
> -  src = fetchurl {
> -    url = "ftp://ftp.fu-berlin.de/pub/unix/mail/procmail/procmail-${version}.tar.gz";
> -    sha256 = "05z1c803n5cppkcq99vkyd5myff904lf9sdgynfqngfk9nrpaz08";
> +  sendmail = msmtp;
> +

This was done intentionnally to indicate that any other package delivering the sendmail capability can be used in place of msmtp. If there is a better way to let package users there is flexibility on that package dependency please let me know how to best do that. Alternatively I can add a # comment on the `buildInputs = [ msmtp ]` line.
