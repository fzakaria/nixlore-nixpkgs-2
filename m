From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mblaze: fix mcom to use file utility.
Date: Tue, 11 Aug 2020 00:13:18 +0000
Message-ID: <94881.rc468253931@nixpkgs.nixlore.dev>
In-Reply-To: <94881.patch.1e777e5ef02c@nixpkgs.nixlore.dev>
References: <94881@nixpkgs.nixlore.dev> <94881.patch.1e777e5ef02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94881#discussion_r468253931
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mblaze/default.nix b/pkgs/applications/networking/mailreaders/mblaze/default.nix
> @@ -26,6 +29,16 @@ stdenv.mkDerivation rec {
> [...]
> +    for x in `find $out/bin "(" -type f -executable ")" -or -type l`
> +    do
> +      wrapProgram $x \
> +        --prefix PATH : $out/bin \
> +        --prefix PATH : ${lib.makeBinPath [
> +	  coreutils file gawk gnugrep gnused less nano
> +	]} \
> +        --set EDITOR nano

This will override the user’s editor choice, which is an impurity we should definitely allow. The only reason I suggested it for testing is that your normal EDITOR would probably not be a full path, and we were emptying PATH. Similarly, we probably shouldn’t include less in the wrapper, because a user might configure a different PAGER. Overall, it comes down to whether something is an implementation detail (like awk) or whether something is a property of the environment the program is running in that should be customisable (like the editor or pager). Does that make sense?
