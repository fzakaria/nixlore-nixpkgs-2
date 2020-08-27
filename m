From: "guillaumecherel" <guillaumecherel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mblaze: fix mcom to use file utility.
Date: Thu, 27 Aug 2020 14:31:47 +0000
Message-ID: <94881.rc478464535@nixpkgs.nixlore.dev>
In-Reply-To: <94881.rc478304487@nixpkgs.nixlore.dev>
References: <94881@nixpkgs.nixlore.dev> <94881.rc478304487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94881#discussion_r478464535
X-GitHub-Login: guillaumecherel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mblaze/default.nix b/pkgs/applications/networking/mailreaders/mblaze/default.nix
> @@ -1,31 +1,54 @@
> [...]
>      install -Dt $out/bin contrib/msuck contrib/mblow
> +
> +    # The following wrappings are used to preserve the executable
> +    # names (the value of $0 in a script). The script mcom is
> +    # designed to be run directly or via symlinks such as mrep. Using
> +    # symlinks changes the value of $0 in the script, and makes it
> +    # behave differently. When using the wrapProgram tool, the resulting
> +    # wrapper breaks this behaviour. The following wrappers preserve it.

I've learned it doesn't work for scripts with shebangs. It does if you remove the shebang, but then you have to explicitly pass it to bash everytime you want to run it…
