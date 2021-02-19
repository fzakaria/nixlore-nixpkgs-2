From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claws-mail{,-gtk3}: refactor and merge
Date: Fri, 19 Feb 2021 09:40:34 +0000
Message-ID: <113663.rc579052411@nixpkgs.nixlore.dev>
In-Reply-To: <113663.patch.c2349bf05245@nixpkgs.nixlore.dev>
References: <113663@nixpkgs.nixlore.dev> <113663.patch.c2349bf05245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113663#discussion_r579052411
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/claws-mail/default.nix b/pkgs/applications/networking/mailreaders/claws-mail/default.nix
> @@ -1,104 +1,167 @@
> [...]
> +    rev = version;
> +    sha256 = "0l4f8q11iyj8pi120lrapgq51k5j64xf0jlczkzbm99rym752ch5";
>    };
>  
> -  outputs = [ "out" "dev" ];
> +  # The corresponding commit in the gtk3 branch.
> +  gtk3src = {
> +    rev = "3.99.0";

This one bugs me a little due to the fact that the special 3.99 tag is not the GTK3 equivalent of the 3.17.8 release. Furthermore, a tagged GTK3 version is new and, as far as I read the mailing list correctly, the 3.99.x (?) releases will be used until version 4.0 is ready.

So maybe the two packages should both use their git tag as versions, `claws-mail` with 3.17.8 and `claws-mail-gtk3` with 3.99.0?
