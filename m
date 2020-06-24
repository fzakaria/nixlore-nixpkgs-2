From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemPackages: clean up
Date: Wed, 24 Jun 2020 19:43:48 +0000
Message-ID: <91213.rc445129320@nixpkgs.nixlore.dev>
In-Reply-To: <91213.rc445128779@nixpkgs.nixlore.dev>
References: <91213@nixpkgs.nixlore.dev> <91213.rc445128779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91213#discussion_r445129320
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -657,6 +657,11 @@ systemd.services.nginx.serviceConfig.ReadWritePaths = [ "/var/www" ];
>       since Nextcloud doesn't support upgrades across multiple major versions.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +      The packages <package>perl</package>, <package>rsync</package> and <package>strace</package> where removed from <option>systemPackages</option>. If you need them, install them again with `<xref linkend="opt-environment.systemPackages"/> = with pkgs; [ perl rsync strace ];` in your <filename>configuration.nix</filename>.

Should it say `<option>environment.systemPackages</option>` rather than `<option>systemPackages</option>`? I would suggest the change formally, but I'm not familiar enough with NixOS release notes norms.
