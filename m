From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Evolution with plugins
Date: Thu, 09 Jul 2020 09:00:39 +0000
Message-ID: <92775.rc452070432@nixpkgs.nixlore.dev>
In-Reply-To: <92775.patch.06c994f26448@nixpkgs.nixlore.dev>
References: <92775@nixpkgs.nixlore.dev> <92775.patch.06c994f26448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92775#discussion_r452070432
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/evolution/evolution/wrapper.nix b/pkgs/applications/networking/mailreaders/evolution/evolution/wrapper.nix
> @@ -0,0 +1,23 @@
> [...]
> +  name = "evolution-with-plugins";
> +  paths = [ evolution evolution-ews gnome3.evolution-data-server];
> +
> +  buildInputs = [ makeWrapper ];
> +
> +  postBuild = ''
> +    wrapProgram $out/bin/evolution \
> +      --set LD_LIBRARY_PATH "$out/lib"

Hmm, cool trick. That circumvents the nested patching issue. But we will need to make sure there are no side effects to child processes.
