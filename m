From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rl-2105: Document /etc/systemd-mutable/system -> boot.extraSystemdUnitPaths
Date: Wed, 14 Apr 2021 10:54:10 +0000
Message-ID: <119368.rc613144159@nixpkgs.nixlore.dev>
In-Reply-To: <119368.rc612871015@nixpkgs.nixlore.dev>
References: <119368@nixpkgs.nixlore.dev> <119368.rc612871015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119368#discussion_r613144159
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2105.xml b/nixos/doc/manual/release-notes/rl-2105.xml
> @@ -941,6 +941,13 @@ environment.systemPackages = [
>       option.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     Before this release, systemd was also reading system units from a undocumented <literal>/etc/systemd-mutable/system</literal> path.
> +     This path has been dropped from the defaults. That path (or others) can be re-enabled by adding it to the
> +     <link linkend="opt-boot.extraSystemdUnitPaths">boot.extraSystemdUnitPaths</link> list.

It still does look in `/nix/var/nix/profiles/default/lib/systemd/system`, and this text suggests a bit that all these paths are gone.

We might be able to move this to the module system too, but for now, it's in there - So I did only apply the grammar suggestions at the front.
